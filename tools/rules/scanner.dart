import 'dart:io';

import 'content_rules.dart';
import 'rule_set.dart';

/// Bir kural ihlali.
final class Violation {
  const new({
    required this.rule,
    required this.severity,
    required this.file,
    required this.line,
    required this.message,
    required this.section,
    this.snippet = '',
  });

  final String rule;
  final Severity severity;
  final String file;

  /// 1 tabanlı; dosya bazlı ihlallerde 1.
  final int line;
  final String message;
  final String section;
  final String snippet;

  Map<String, Object> toJson() => {
    'rule': rule,
    'severity': severity.name,
    'file': file,
    'line': line,
    'message': message,
    'section': section,
    'snippet': snippet,
  };
}

/// Taranacak dosya: [addedLines] `null` ise dosyanın tamamı yeni/denetlenir.
final class ScanTarget {
  const new(this.path, {this.addedLines, this.baseContent});

  final String path;
  final Set<int>? addedLines;

  /// Base'deki içerik (dosya yeni ise `null`); dosya sınırı ratchet'i için.
  final String? baseContent;
}

final RegExp _publicWidget = RegExp(
  r'^(?:final |abstract |sealed |base )*class [A-Z]\w* extends '
  r'(?:StatelessWidget|StatefulWidget)\b',
  multiLine: true,
);
final RegExp _catch = RegExp(r'\bcatch\s*\(');

/// Hata raporlanıyor ya da (e, st) raporlayan bir yardımcıya iletiliyor.
final RegExp _reports = RegExp(r'recordError|\b_fail\(|\(\s*e\s*,\s*st\b');

List<Violation> scan(ScanTarget target) {
  final file = File(target.path);
  if (!file.existsSync()) return const [];
  final content = file.readAsStringSync();
  final lines = content.split('\n');
  final added = target.addedLines;
  final violations = <Violation>[];

  bool ignored(int index, String rule) {
    for (final i in [index, index - 1]) {
      if (i < 0) continue;
      final match = ignoreComment.firstMatch(lines[i]);
      if (match != null &&
          match.group(1)!.split(',').map((e) => e.trim()).contains(rule)) {
        return true;
      }
    }
    return false;
  }

  void add(
    String rule,
    int index,
    String message,
    String section, [
    Severity severity = Severity.error,
  ]) {
    if (ignored(index, rule)) return;
    violations.add(
      Violation(
        rule: rule,
        severity: severity,
        file: target.path,
        line: index + 1,
        message: message,
        section: section,
        snippet: lines[index].trim(),
      ),
    );
  }

  final isCubit = target.path.endsWith('_cubit.dart');
  for (var i = 0; i < lines.length; i++) {
    if (added != null && !added.contains(i + 1)) continue;
    final line = lines[i];
    if (line.trimLeft().startsWith('//')) continue;
    for (final rule in lineRules) {
      if (rule.appliesTo(target.path) && rule.pattern.hasMatch(line)) {
        add(rule.id, i, rule.message, rule.section, rule.severity);
      }
    }
    // § 13: cubit'teki her catch hatayı raporlar.
    if (isCubit && _catch.hasMatch(line)) {
      final end = (i + 8).clamp(0, lines.length);
      final body = [lines[i].split(_catch).last, ...lines.sublist(i + 1, end)];
      if (!body.any(_reports.hasMatch)) {
        add(
          'catch-without-report',
          i,
          'Catch bloğu DIManager.errorReporter.recordError çağırmalı.',
          '§ 13.2',
        );
      }
    }
  }

  final quoted = tripleQuotedLines(lines);
  final checkNumbers = !magicNumberAllowed.any(target.path.contains);
  final ui = isUiPath(target.path);
  for (var i = 0; i < lines.length; i++) {
    if (added != null && !added.contains(i + 1)) continue;
    if (quoted.contains(i)) continue;
    final comment = commentIn(lines[i]);
    if (comment != null) add('no-comments', i, comment, '§ 15.1');
    if (checkNumbers) {
      final message = magicNumberIn(lines[i], ui: ui);
      if (message != null) add('magic-number', i, message, '§ 8');
    }
    for (final hit in structureHits(target.path, lines[i])) {
      add(hit.rule, i, hit.message, hit.section, hit.severity);
    }
  }

  violations.addAll(_fileChecks(target, content, lines.length));
  return violations;
}

List<Violation> _fileChecks(ScanTarget target, String content, int length) {
  final result = <Violation>[];
  final base = target.baseContent;
  final isNew = target.addedLines == null || base == null;

  // § 4A: 300 satır. Yeni dosya ya da büyüyen aşan dosya hata verir.
  final lineCount = content.endsWith('\n') ? length - 1 : length;
  final baseCount = base == null ? 0 : '\n'.allMatches(base).length;
  if (lineCount > maxFileLines && (isNew || lineCount > baseCount)) {
    result.add(
      Violation(
        rule: 'file-too-long',
        severity: Severity.error,
        file: target.path,
        line: 1,
        message: isNew || baseCount <= maxFileLines
            ? 'Dosya $lineCount satır (sınır $maxFileLines); '
                  'sorumluluğa göre bölün.'
            : 'Sınırı aşan dosya büyüdü ($baseCount → $lineCount); '
                  'aşan dosyalar büyütülemez.',
        section: '§ 4A',
      ),
    );
  }

  // § 5.1: dosya başına bir public widget.
  final widgets = _publicWidget.allMatches(content).length;
  final baseWidgets = base == null ? 0 : _publicWidget.allMatches(base).length;
  if (widgets > 1 && (isNew || widgets > baseWidgets)) {
    result.add(
      Violation(
        rule: 'multiple-public-widgets',
        severity: Severity.error,
        file: target.path,
        line: 1,
        message:
            'Dosyada $widgets public widget var; her biri kendi '
            'dosyasında olmalı.',
        section: '§ 5.1',
      ),
    );
  }
  return result;
}
