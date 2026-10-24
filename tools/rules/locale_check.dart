import 'dart:convert';
import 'dart:io';

import 'rule_set.dart';
import 'scanner.dart';

const _dir = 'assets/locales';
const _reference = 'tr';
const _languages = ['tr', 'en'];

/// § 14: her anahtar desteklenen dillerin hepsinde bulunur ve boş değildir.
/// Referans dil Türkçedir; eksik ve fazla anahtarlar dil başına raporlanır.
List<Violation> checkLocales() {
  final keys = {for (final lang in _languages) lang: _flatten(_read(lang))};
  final reference = keys[_reference]!;
  final violations = <Violation>[];

  for (final lang in _languages) {
    final own = keys[lang]!;
    final file = '$_dir/$lang.json';
    for (final key in reference.keys.where((k) => !own.containsKey(k))) {
      violations.add(_violation(file, key, 'Anahtar eksik: $key'));
    }
    if (lang == _reference) continue;
    for (final key in own.keys.where((k) => !reference.containsKey(k))) {
      violations.add(
        _violation(file, key, '$_reference.json içinde olmayan anahtar: $key'),
      );
    }
    for (final entry in own.entries.where((e) => e.value.trim().isEmpty)) {
      violations.add(
        _violation(file, entry.key, 'Boş çeviri: ${entry.key}'),
      );
    }
  }
  return violations;
}

Violation _violation(String file, String key, String message) => Violation(
  rule: 'locale-mismatch',
  severity: Severity.error,
  file: file,
  line: 1,
  message: message,
  section: '§ 14',
  snippet: key,
);

Map<String, dynamic> _read(String lang) {
  var text = File('$_dir/$lang.json').readAsStringSync();
  if (text.startsWith('﻿')) text = text.substring(1);
  return jsonDecode(text) as Map<String, dynamic>;
}

Map<String, String> _flatten(Map<String, dynamic> json, [String prefix = '']) {
  final result = <String, String>{};
  json.forEach((key, value) {
    final path = prefix.isEmpty ? key : '$prefix.$key';
    if (value is Map<String, dynamic>) {
      result.addAll(_flatten(value, path));
    } else {
      result[path] = '$value';
    }
  });
  return result;
}
