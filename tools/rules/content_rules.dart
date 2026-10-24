/// Satır bazlı regex'le ifade edilemeyen içerik kuralları: magic number,
/// yorum yasağı, freezed state/model, servislerde hata yutma.
library;

import 'rule_set.dart';

/// Bir satırdaki içerik kuralı ihlali.
typedef ContentHit = ({
  String rule,
  String message,
  String section,
  Severity severity,
});

/// Token kaynakları: sayısal değerler yalnızca burada tanımlanır.
const magicNumberAllowed = [
  'lib/product/utils/constants/',
  'lib/product/utils/enums/',
  'lib/product/utils/extensions/color_ext.dart',
];

bool isUiPath(String path) =>
    RegExp('lib/features/.+/(view|widget|mixin)/').hasMatch(path) ||
    path.contains('lib/product/components/') ||
    path.endsWith('lib/app.dart');

final _stringOrComment = RegExp(
  r"""'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*"|//.*$""",
);
final _number = RegExp(
  r'(?<![\w.$])(0x[0-9A-Fa-f]+|\d+(?:\.\d+)?|\.\d+)(?![\w])',
);
final _trivial = RegExp(r'^(0|1|2)(\.0+)?$');
final _namedDeclaration = RegExp(
  r'^\s*(static\s+)?(const|final)\s+([\w<>?]+\s+)?_?\w+\s*=|'
  r'^\s*[\w<>?]+\s+get\s+\w+\s*=>',
);
final _uiArgument = RegExp(
  r'\b(width|height|size|strokeWidth|thickness|blurRadius|spreadRadius|'
  'elevation|fontSize|letterSpacing|radius|flex|dimension|maxLines|'
  r'itemCount):\s*-?[\d.]',
);

/// § 8: sayı yerine token (UI) ya da isimli sabit (iş kuralı).
String? magicNumberIn(String line, {required bool ui}) {
  final code = line.replaceAll(_stringOrComment, '');
  if (code.trimLeft().startsWith('@JsonValue')) return null;
  if (ui && _uiArgument.hasMatch(code)) {
    return 'UI değeri için token kullanın (AppSizes, AppBorderWidths…).';
  }
  final numbers = _number
      .allMatches(code)
      .map((m) => m.group(1)!)
      .where((n) => !_trivial.hasMatch(n));
  if (numbers.isEmpty) return null;
  if (_namedDeclaration.hasMatch(code)) {
    final uiDouble = ui && RegExp(r'\bdouble\b|=\s*-?\d*\.\d').hasMatch(code);
    if (!uiDouble) return null;
    return 'UI ölçüsü yerel sabit olamaz; token kullanın.';
  }
  return 'Magic number (${numbers.join(', ')}): token ya da isimli sabit '
      'kullanın.';
}

/// `'''` / `"""` içindeki satırlar (ör. docx şablonları) yorum ve sayı
/// denetiminden muaftır.
Set<int> tripleQuotedLines(List<String> lines) {
  final inside = <int>{};
  String? open;
  for (var i = 0; i < lines.length; i++) {
    if (open != null) inside.add(i);
    for (final quote in RegExp("'''|\"\"\"").allMatches(lines[i])) {
      final q = quote.group(0)!;
      if (open == null) {
        open = q;
      } else if (open == q) {
        open = null;
      }
    }
  }
  return inside;
}

final _stringLiteral = RegExp(
  r"r?'(?:\\.|[^'\\])*'"
  r'|r?"(?:\\.|[^"\\])*"',
);
final _functionalComment = RegExp(
  r'^//\s*(ignore:|ignore_for_file:|rules-ignore:)',
);

/// § 15.1: kodda açıklama yorumu tutulmaz; yalnızca `// ignore…` ve
/// `// rules-ignore:` direktifleri kalır.
String? commentIn(String line) {
  final code = line.replaceAll(_stringLiteral, '""');
  final index = code.indexOf(RegExp(r'//|/\*'));
  if (index < 0) return null;
  final comment = code.substring(index).trimLeft();
  if (_functionalComment.hasMatch(comment)) return null;
  return 'Açıklama yorumu yazılmaz; kodu isimlerle anlatın.';
}

const _clientModels = ['scenario_model.dart', 'model_settings_model.dart'];

final _equatable = RegExp(r'\bextends\s+Equatable\b');
final _manualCopyWith = RegExp(r'^\s*\w+(<\w+>)?\s+copyWith\(\{?');
final _clearFlag = RegExp(
  r'\bclear[A-Z]\w*\s*:\s*(true|false)\b|bool\s+clear[A-Z]\w*\b',
);
final _swallow = RegExp(r'\}\s*on\s+\w+\s*\{');

bool _isState(String path) => path.endsWith('_state.dart');

bool _isBackendModel(String path) =>
    path.contains('lib/product/models/') && !_clientModels.any(path.contains);

/// Satır başına yapısal kurallar.
List<ContentHit> structureHits(String path, String line) {
  final hits = <ContentHit>[];
  void hit(String rule, String message, String section) => hits.add((
    rule: rule,
    message: message,
    section: section,
    severity: Severity.error,
  ));

  if (_isState(path) && _equatable.hasMatch(line)) {
    hit('equatable-state', 'State freezed olmalı (`@freezed`).', '§ 4.1');
  }
  if (_isBackendModel(path) && _equatable.hasMatch(line)) {
    hit('equatable-model', 'Backend modeli freezed olmalı.', '§ 12.2');
  }
  if ((_isState(path) || _isBackendModel(path)) &&
      _manualCopyWith.hasMatch(line)) {
    hit(
      'manual-copywith',
      'copyWith elle yazılmaz; freezed üretir.',
      '§ 4.1',
    );
  }
  if ((_isState(path) || _isBackendModel(path)) && _clearFlag.hasMatch(line)) {
    hit(
      'copywith-clear-flag',
      'clearX bayrağı yerine copyWith(alan: null) kullanın.',
      '§ 4.1',
    );
  }
  if (path.contains('lib/product/services/') && _swallow.hasMatch(line)) {
    hit(
      'service-swallow',
      'Servis hatayı yutmamalı; fırlatın ya da raporlayın.',
      '§ 12.1a',
    );
  }
  return hits;
}
