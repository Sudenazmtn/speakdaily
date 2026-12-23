import 'dart:async';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/services/ai/model_fallback.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';

void main() {
  const timeout = Duration(milliseconds: 20);
  late ModelFallback fallback;
  late List<String> calls;

  setUp(() {
    fallback = ModelFallback(const ConsoleErrorReporter());
    calls = [];
  });

  ModelRequest<String> replies(String name) => () async {
    calls.add(name);
    return name;
  };

  ModelRequest<String> hangs(String name) => () {
    calls.add(name);
    return Completer<String>().future;
  };

  ModelRequest<String> fails(String name, Exception error) => () async {
    calls.add(name);
    throw error;
  };

  test('uses only the primary model while it answers', () async {
    final reply = await fallback.run(
      primary: replies('primary'),
      backup: replies('backup'),
      timeout: timeout,
    );

    expect(reply, 'primary');
    expect(calls, ['primary']);
  });

  test('switches when the primary model hangs and stays there', () async {
    Future<String> ask() => fallback.run(
      primary: hangs('primary'),
      backup: replies('backup'),
      timeout: timeout,
    );

    expect(await ask(), 'backup');
    expect(await ask(), 'backup');
    expect(calls, ['primary', 'backup', 'backup']);
  });

  test('switches when the primary model is overloaded', () async {
    final reply = await fallback.run(
      primary: fails('primary', ServerException('overloaded')),
      backup: replies('backup'),
      timeout: timeout,
    );

    expect(reply, 'backup');
  });

  test('returns to the primary model when the backup breaks', () async {
    await fallback.run(
      primary: hangs('primary'),
      backup: replies('backup'),
      timeout: timeout,
    );
    calls.clear();

    final reply = await fallback.run(
      primary: replies('primary'),
      backup: fails('backup', ServerException('overloaded')),
      timeout: timeout,
    );

    expect(reply, 'primary');
    expect(calls, ['backup', 'primary']);
  });

  test('times out instead of waiting forever when both hang', () async {
    await expectLater(
      fallback.run(
        primary: hangs('primary'),
        backup: hangs('backup'),
        timeout: timeout,
      ),
      throwsA(isA<TimeoutException>()),
    );
  });

  test('does not try the backup for configuration errors', () async {
    await expectLater(
      fallback.run(
        primary: fails('primary', InvalidApiKey('bad key')),
        backup: replies('backup'),
        timeout: timeout,
      ),
      throwsA(isA<InvalidApiKey>()),
    );
    expect(calls, ['primary']);
  });

  test('times out without a backup model', () async {
    await expectLater(
      fallback.run<String>(
        primary: hangs('primary'),
        backup: null,
        timeout: timeout,
      ),
      throwsA(isA<TimeoutException>()),
    );
  });
}
