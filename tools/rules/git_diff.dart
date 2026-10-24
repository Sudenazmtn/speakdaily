import 'dart:io';

import 'rule_set.dart';
import 'scanner.dart';

/// [base] ile çalışma ağacı arasındaki değişen `lib/` dosyaları ve eklenen
/// satırları. Commit'lenmemiş ve izlenmeyen dosyalar da dahildir (yerelde
/// PR öncesi kontrol için).
List<ScanTarget> changedTargets(String base) {
  final mergeBase = _git(['merge-base', base, 'HEAD']).trim();
  final diff = _git([
    'diff',
    '-U0',
    '--no-color',
    '--diff-filter=AMR',
    mergeBase,
    '--',
    'lib',
  ]);

  final added = <String, Set<int>>{};
  String? current;
  final hunk = RegExp(r'^@@ -\d+(?:,\d+)? \+(\d+)(?:,(\d+))? @@');
  for (final line in diff.split('\n')) {
    if (line.startsWith('+++ ')) {
      final path = line.substring(4);
      current = path == '/dev/null' ? null : path.replaceFirst('b/', '');
      if (current != null) added.putIfAbsent(current, () => {});
      continue;
    }
    final match = hunk.firstMatch(line);
    if (match == null || current == null) continue;
    final start = int.parse(match.group(1)!);
    final count = int.parse(match.group(2) ?? '1');
    for (var i = 0; i < count; i++) {
      added[current]!.add(start + i);
    }
  }

  final untracked = _git([
    'ls-files',
    '--others',
    '--exclude-standard',
    'lib',
  ]).split('\n').where((p) => p.isNotEmpty);

  return [
    for (final MapEntry(key: path, value: lines) in added.entries)
      if (_isDart(path))
        ScanTarget(
          path,
          addedLines: lines,
          baseContent: _gitOrNull(['show', '$mergeBase:$path']),
        ),
    for (final path in untracked)
      if (_isDart(path)) ScanTarget(path),
  ];
}

/// `lib/` altındaki tüm elle yazılmış dosyalar (tam tarama).
List<ScanTarget> allTargets() => [
  for (final entity in Directory('lib').listSync(recursive: true))
    if (entity is File && _isDart(entity.path))
      ScanTarget(entity.path.replaceAll(r'\', '/')),
];

bool _isDart(String path) => path.endsWith('.dart') && !isGenerated(path);

String _git(List<String> args) {
  final result = Process.runSync('git', args);
  if (result.exitCode != 0) {
    throw ProcessException('git', args, '${result.stderr}', result.exitCode);
  }
  return result.stdout as String;
}

String? _gitOrNull(List<String> args) {
  final result = Process.runSync('git', args);
  return result.exitCode == 0 ? result.stdout as String : null;
}
