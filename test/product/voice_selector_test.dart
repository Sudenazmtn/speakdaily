import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/services/speech/voice_selector.dart';

void main() {
  test('prefers a natural en-US voice over the Turkish system default', () {
    final voice = VoiceSelector.pick([
      {'name': 'Microsoft Tolga - Turkish (Turkey)', 'locale': 'tr-TR'},
      {'name': 'Microsoft David - English (United States)', 'locale': 'en-US'},
      {
        'name': 'Microsoft Aria Online (Natural) - English (United States)',
        'locale': 'en-US',
      },
      {'name': 'Google UK English Female', 'locale': 'en-GB'},
    ]);
    expect(voice?['name'], contains('Aria Online (Natural)'));
    expect(voice?['locale'], 'en-US');
  });

  test('prefers Google US English in Chrome when no natural voice exists', () {
    final voice = VoiceSelector.pick([
      {'name': 'Microsoft David - English (United States)', 'locale': 'en-US'},
      {'name': 'Google US English', 'locale': 'en-US'},
    ]);
    expect(voice?['name'], 'Google US English');
  });

  test('prefers Android network voices and accepts underscore locales', () {
    final voice = VoiceSelector.pick([
      {'name': 'en-us-x-sfg-local', 'locale': 'en_US'},
      {'name': 'en-us-x-sfg-network', 'locale': 'en_US'},
      {'name': 'tr-tr-x-mfm-network', 'locale': 'tr_TR'},
    ]);
    expect(voice?['name'], 'en-us-x-sfg-network');
  });

  test('prefers enhanced quality on iOS', () {
    final voice = VoiceSelector.pick([
      {'name': 'Samantha', 'locale': 'en-US', 'quality': 'default'},
      {'name': 'Ava', 'locale': 'en-US', 'quality': 'enhanced'},
    ]);
    expect(voice?['name'], 'Ava');
  });

  test('falls back to another English locale, never to Turkish', () {
    final voice = VoiceSelector.pick([
      {'name': 'Microsoft Tolga - Turkish (Turkey)', 'locale': 'tr-TR'},
      {'name': 'Google UK English Male', 'locale': 'en-GB'},
    ]);
    expect(voice?['locale'], 'en-GB');
    expect(
      VoiceSelector.pick([
        {'name': 'Microsoft Tolga', 'locale': 'tr-TR'},
      ]),
      isNull,
    );
  });

  test('ignores malformed entries', () {
    expect(VoiceSelector.pick([null, 'voice', <String, String>{}]), isNull);
  });
}
