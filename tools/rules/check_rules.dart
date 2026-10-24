// SpeakDaily kod kuralı denetleyicisi.
//
// PR modu (CI ve yerel): yalnızca base'e göre EKLENEN satırları ve değişen
// dosyaları denetler; eski kod PR'ı kırmaz, yeni kod temiz olmak zorunda.
//   dart run tools/rules/check_rules.dart --base origin/main
//
// Tam tarama: tüm lib/ — baseline'a göre ratchet (sayı artarsa hata).
//   dart run tools/rules/check_rules.dart --all --baseline tools/rules/baseline.json
//   dart run tools/rules/check_rules.dart --all --write-baseline tools/rules/baseline.json
//
// Seçenekler:
//   --markdown <dosya>  Markdown raporu yazar (PR yorumu / job özeti)
//   --json <dosya>      JSON raporu yazar
//   --github            GitHub Actions annotation'ları basar
//   --no-locales        6 dil anahtar eşitliği kontrolünü atlar
//   --no-skills         skill/README ↔ kod senkron kontrolünü atlar
import 'dart:convert';
import 'dart:io';

import 'git_diff.dart';
import 'locale_check.dart';
import 'reporter.dart';
import 'rule_set.dart';
import 'scanner.dart';
import 'skill_check.dart';

void main(List<String> args) {
  String? option(String name) {
    final i = args.indexOf(name);
    return i >= 0 && i + 1 < args.length ? args[i + 1] : null;
  }

  final base = option('--base');
  final all = args.contains('--all');
  if (base == null && !all) {
    stderr.writeln('Kullanım: --base <ref> ya da --all (bkz. dosya başı).');
    exitCode = 64;
    return;
  }

  final targets = all ? allTargets() : changedTargets(base!);
  final violations =
      [
        for (final target in targets) ...scan(target),
        if (!args.contains('--no-locales')) ...checkLocales(),
        if (!args.contains('--no-skills')) ...checkSkills(),
      ]..sort((a, b) {
        final file = a.file.compareTo(b.file);
        return file != 0 ? file : a.line.compareTo(b.line);
      });

  final scope = all
      ? 'tüm lib/'
      : '${targets.length} değişen dosya, base: `$base`';

  final writeBaseline = option('--write-baseline');
  if (writeBaseline != null) {
    const encoder = JsonEncoder.withIndent('  ');
    File(
      writeBaseline,
    ).writeAsStringSync('${encoder.convert(_countByRule(violations))}\n');
    stdout.writeln('Baseline yazıldı: $writeBaseline');
    return;
  }

  final markdown = option('--markdown');
  if (markdown != null) {
    File(markdown).writeAsStringSync(toMarkdown(violations, scope: scope));
  }
  final json = option('--json');
  if (json != null) File(json).writeAsStringSync(toJson(violations));
  if (args.contains('--github') && violations.isNotEmpty) {
    stdout.writeln(toGithub(violations));
  }
  stdout.writeln(toText(violations));

  final baseline = option('--baseline');
  final failed = baseline == null
      ? violations.any((v) => v.severity == Severity.error)
      : _exceedsBaseline(violations, baseline);
  if (failed) exitCode = 1;
}

Map<String, int> _countByRule(List<Violation> violations) {
  final counts = <String, int>{};
  for (final v in violations.where((v) => v.severity == Severity.error)) {
    counts[v.rule] = (counts[v.rule] ?? 0) + 1;
  }
  return Map.fromEntries(
    counts.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
  );
}

/// Ratchet: kural başına hata sayısı baseline'ı geçemez.
bool _exceedsBaseline(List<Violation> violations, String path) {
  final file = File(path);
  final allowed = file.existsSync()
      ? (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value as int),
        )
      : <String, int>{};
  var exceeded = false;
  _countByRule(violations).forEach((rule, count) {
    final limit = allowed[rule] ?? 0;
    if (count > limit) {
      stderr.writeln('Ratchet: $rule $count > baseline $limit');
      exceeded = true;
    }
  });
  return exceeded;
}
