import 'dart:convert';

import 'rule_set.dart';
import 'scanner.dart';

const _skillPath = '.claude/skills/speakdaily-*';

/// Satır satır, terminal için.
String toText(List<Violation> violations) {
  if (violations.isEmpty) return 'Kural ihlali yok.';
  final buffer = StringBuffer();
  for (final v in violations) {
    final tag = v.severity == Severity.error ? 'HATA ' : 'UYARI';
    buffer.writeln(
      '$tag ${v.file}:${v.line}  [${v.rule}] ${v.message} (${v.section})',
    );
  }
  buffer.write(_summaryLine(violations));
  return buffer.toString();
}

/// GitHub Actions annotation'ları: PR diff'inde satırın yanında görünür.
String toGithub(List<Violation> violations) => [
  for (final v in violations) _annotation(v),
].join('\n');

String _annotation(Violation v) {
  final level = v.severity == Severity.error ? 'error' : 'warning';
  return '::$level file=${v.file},line=${v.line},title=${v.rule}::'
      '${v.message} (${v.section})';
}

String toJson(List<Violation> violations) =>
    const JsonEncoder.withIndent('  ').convert({
      'errors': _count(violations, Severity.error),
      'warnings': _count(violations, Severity.warning),
      'violations': [for (final v in violations) v.toJson()],
    });

/// PR yorumu / job özeti için Markdown.
String toMarkdown(List<Violation> violations, {required String scope}) {
  final buffer = StringBuffer()
    ..writeln('### Kod kuralları ($scope)')
    ..writeln();
  if (violations.isEmpty) {
    buffer.writeln('✅ Kural ihlali bulunmadı.');
    return buffer.toString();
  }
  final errors = _count(violations, Severity.error);
  final warnings = _count(violations, Severity.warning);
  buffer
    ..writeln(
      errors > 0
          ? "❌ **$errors hata**, $warnings uyarı. Hatalar PR'ı bloklar."
          : '⚠️ $warnings uyarı (bloklamaz; gerekçeli değilse düzeltin).',
    )
    ..writeln()
    ..writeln('| Kural | Bölüm | Seviye | Adet |')
    ..writeln('|---|---|---|---:|');

  final byRule = <String, List<Violation>>{};
  for (final v in violations) {
    (byRule[v.rule] ??= []).add(v);
  }
  final rules = byRule.keys.toList()
    ..sort((a, b) {
      final severity = byRule[a]!.first.severity.index.compareTo(
        byRule[b]!.first.severity.index,
      );
      return severity != 0 ? severity : a.compareTo(b);
    });
  for (final rule in rules) {
    final first = byRule[rule]!.first;
    final level = first.severity == Severity.error ? 'hata' : 'uyarı';
    buffer.writeln(
      '| `$rule` | ${first.section} | $level | ${byRule[rule]!.length} |',
    );
  }

  buffer
    ..writeln()
    ..writeln('<details><summary>Ayrıntılar</summary>')
    ..writeln();
  for (final rule in rules) {
    final list = byRule[rule]!;
    buffer
      ..writeln('**`$rule`** — ${list.first.message}')
      ..writeln();
    for (final v in list.take(50)) {
      final snippet = v.snippet.isEmpty ? '' : ' — `${_escape(v.snippet)}`';
      buffer.writeln('- `${v.file}:${v.line}`$snippet');
    }
    if (list.length > 50) {
      buffer.writeln('- … ve ${list.length - 50} tane daha');
    }
    buffer.writeln();
  }
  buffer
    ..writeln('</details>')
    ..writeln()
    ..writeln(
      'Kurallar: `$_skillPath` (§ → skill eşlemesi: `speakdaily-flutter` § 0). '
      'Bilinçli istisna için satıra '
      '`// rules-ignore: <kural> — <gerekçe>` ekleyin (§ 17).',
    );
  return buffer.toString();
}

String _summaryLine(List<Violation> violations) =>
    '\n${_count(violations, Severity.error)} hata, '
    '${_count(violations, Severity.warning)} uyarı.';

int _count(List<Violation> violations, Severity severity) =>
    violations.where((v) => v.severity == severity).length;

String _escape(String text) {
  final short = text.length > 100 ? '${text.substring(0, 100)}…' : text;
  return short.replaceAll('`', "'").replaceAll('|', r'\|');
}
