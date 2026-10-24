import 'dart:io';

import 'rule_set.dart';
import 'scanner.dart';

/// Skill'lerin ve README'nin kodla senkron kalmasını denetler: anılan
/// `AppX.member` / `DIManager.x` / `LocaleKeys.x` API'leri ve `lib/`,
/// `tools/` yolları gerçekten var olmalı. `❌` ile başlayan yanlış örnek
/// blokları atlanır.
List<Violation> checkSkills() {
  final docs = [
    ...Directory('.claude/skills')
        .listSync()
        .whereType<Directory>()
        .where(
          (d) => d.uri.pathSegments.any((s) => s.startsWith('speakdaily-')),
        )
        .map((d) => File('${d.path.replaceAll(r'\', '/')}/SKILL.md'))
        .where((f) => f.existsSync()),
    File('README.md'),
  ];
  final index = _CodeIndex.build();
  final violations = <Violation>[];
  for (final doc in docs) {
    final lines = doc.readAsLinesSync();
    var inWrongExample = false;
    var inCode = false;
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.trimLeft().startsWith('```')) {
        inCode = !inCode;
        if (!inCode) inWrongExample = false;
        continue;
      }
      if (line.contains('❌')) inWrongExample = true;
      if (line.contains('✅')) inWrongExample = false;
      if (inWrongExample) continue;
      for (final problem in index.problemsIn(line)) {
        violations.add(
          Violation(
            rule: 'skill-drift',
            severity: Severity.error,
            file: doc.path,
            line: i + 1,
            message: problem,
            section: '§ 17.1',
            snippet: line.trim(),
          ),
        );
      }
    }
  }
  return violations;
}

final class _CodeIndex {
  new(this._declarations);

  factory build() {
    final declarations = <String, String>{};
    final declaration = RegExp(
      '^(?:abstract |final |sealed |base |interface )*'
      '(?:class|extension|enum|mixin) '
      r'(\w+)',
      multiLine: true,
    );
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (entity.path.endsWith('.freezed.dart')) continue;
      final text = entity.readAsStringSync();
      for (final m in declaration.allMatches(text)) {
        declarations.update(
          m.group(1)!,
          (v) => '$v\n$text',
          ifAbsent: () => text,
        );
      }
    }
    return _CodeIndex(declarations);
  }

  final Map<String, String> _declarations;

  static final _memberRef = RegExp(
    r'\b(App[A-Z]\w*|DIManager|LocaleKeys|ErrorMessageMapper)\.([a-z_]\w*)',
  );
  static final _pathRef = RegExp(r'`((?:lib|tools)/[\w/.\-*]+)`');
  static final _placeholder = RegExp(r'^(x[A-Z]\w*|x|errors_)$');

  List<String> problemsIn(String line) {
    final problems = <String>[];
    for (final m in _memberRef.allMatches(line)) {
      final owner = m.group(1)!;
      final member = m.group(2)!;
      if (_placeholder.hasMatch(member)) continue;
      final source = _declarations[owner];
      if (source == null) {
        problems.add('`$owner` kodda tanımlı değil.');
      } else if (!RegExp('\\b${RegExp.escape(member)}\\b').hasMatch(source)) {
        problems.add('`$owner.$member` kodda yok.');
      }
    }
    for (final m in _pathRef.allMatches(line)) {
      final path = m.group(1)!;
      if (path.contains('*') || path.contains('<')) continue;
      final clean = path.endsWith('/')
          ? path.substring(0, path.length - 1)
          : path;
      if (!File(clean).existsSync() && !Directory(clean).existsSync()) {
        problems.add('`$path` yolu yok.');
      }
    }
    return problems;
  }
}
