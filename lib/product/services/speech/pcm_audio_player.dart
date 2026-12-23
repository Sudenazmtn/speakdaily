import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:speakdaily/product/services/speech/voice_player.dart';
import 'package:speakdaily/product/utils/constants/app_ai_constants.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

final class PcmAudioPlayer implements VoicePlayer {
  final SoLoud _soloud = SoLoud.instance;

  Future<void>? _initialization;
  Completer<void>? _playback;

  @override
  Future<void> play(
    Stream<Uint8List> chunks, {
    required VoidCallback onStart,
  }) async {
    await stop();
    final playback = Completer<void>();
    _playback = playback;
    await (_initialization ??= _soloud.init(
      sampleRate: AppAiConstants.voiceSampleRate,
      channels: Channels.mono,
    ));
    if (playback.isCompleted) return;
    final source = _soloud.setBufferStream(
      bufferingType: BufferingType.released,
      bufferingTimeNeeds: AppAiConstants.voiceBufferSeconds,
    );
    final feeding = _feed(source, chunks, playback, onStart);
    try {
      await playback.future;
    } finally {
      feeding.cancel().ignore();
      await _soloud.disposeSource(source);
    }
  }

  @override
  Future<void> stop() async {
    final playback = _playback;
    _playback = null;
    if (playback != null && !playback.isCompleted) playback.complete();
  }

  StreamSubscription<Uint8List> _feed(
    AudioSource source,
    Stream<Uint8List> chunks,
    Completer<void> playback,
    VoidCallback onStart,
  ) {
    final finished = source.allInstancesFinished.first;
    var started = false;

    void guard(VoidCallback action) {
      if (playback.isCompleted) return;
      try {
        action();
      } on Object catch (e, st) {
        playback.completeError(e, st);
      }
    }

    return chunks.listen(
      (chunk) => guard(() {
        _soloud.addAudioDataStream(source, chunk);
        if (started) return;
        _soloud.play(source);
        started = true;
        onStart();
      }),
      onError: (Object e, StackTrace st) =>
          guard(() => Error.throwWithStackTrace(e, st)),
      onDone: () => guard(() {
        if (!started) {
          throw const ConversationException(ConversationError.emptyReply);
        }
        _soloud.setDataIsEnded(source);
        finished.then((_) => guard(playback.complete)).ignore();
      }),
      cancelOnError: true,
    );
  }
}
