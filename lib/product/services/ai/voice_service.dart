import 'dart:typed_data';

abstract interface class VoiceService {
  Stream<Uint8List> synthesize(String text);
}
