import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/services/ai/voice_service.dart';
import 'package:speakdaily/product/services/speech/device_speech_service.dart';
import 'package:speakdaily/product/services/speech/voice_player.dart';
import 'package:speakdaily/product/utils/error/console_error_reporter.dart';

final class _FakeVoice implements VoiceService {
  new(this._chunks);

  final Stream<Uint8List> Function() _chunks;

  @override
  Stream<Uint8List> synthesize(String text) => _chunks();
}

final class _FakePlayer implements VoicePlayer {
  Completer<void>? _playback;

  @override
  Future<void> play(
    Stream<Uint8List> chunks, {
    required VoidCallback onStart,
  }) async {
    final playback = _playback = Completer<void>();
    var started = false;
    final feeding = chunks.listen(
      (_) {
        if (!started) onStart();
        started = true;
      },
      onError: playback.completeError,
      onDone: playback.complete,
      cancelOnError: true,
    );
    await playback.future.whenComplete(() => feeding.cancel().ignore());
  }

  @override
  Future<void> stop() async {
    final playback = _playback;
    if (playback != null && !playback.isCompleted) playback.complete();
  }
}

void main() {
  const tts = MethodChannel('flutter_tts');
  final chunk = Uint8List(2);
  late List<String> spokenByDevice;

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    spokenByDevice = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(tts, (call) async {
          if (call.method == 'speak') spokenByDevice.add('${call.arguments}');
          return 1;
        });
  });

  DeviceSpeechService serviceWith(Stream<Uint8List> Function() chunks) =>
      DeviceSpeechService(
        const ConsoleErrorReporter(),
        voice: _FakeVoice(chunks),
        player: _FakePlayer(),
      );

  test('keeps the device voice silent when the cloud voice plays', () async {
    await serviceWith(() => Stream.value(chunk)).speak('Hello');

    expect(spokenByDevice, isEmpty);
  });

  test('falls back to the device voice when no audio starts', () async {
    await serviceWith(
      () => Stream.error(Exception('quota exceeded')),
    ).speak('Hello');

    expect(spokenByDevice, hasLength(1));
    expect(spokenByDevice.single, contains('Hello'));
  });

  test('does not repeat the sentence when audio breaks midway', () async {
    await serviceWith(() async* {
      yield chunk;
      throw Exception('connection lost');
    }).speak('Hello');

    expect(spokenByDevice, isEmpty);
  });

  test('stays silent when stopped before the audio arrives', () async {
    final service = serviceWith(
      StreamController<Uint8List>().stream.asBroadcastStream,
    );
    final speaking = service.speak('Hello');
    await pumpEventQueue();
    await service.stopSpeaking();
    await speaking;

    expect(spokenByDevice, isEmpty);
  });
}
