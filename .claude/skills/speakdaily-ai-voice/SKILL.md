---
name: speakdaily-ai-voice
description: SpeakDaily'nin AI ve ses katmanı kuralları ve tarifleri: Firebase AI Logic + Gemini (model adı Remote Config'ten, sohbet modelinde düşük düşünme seviyesi, rapor için JSON şeması), prompt yazım kuralları, App Check zorunluluğu ve demo modu, SpeechService (konuşma tanıma + seslendirme, ikisi asla aynı anda değil, mikrofon seviyesi normalizasyonu), sırayla konuşma tur motoru (ConversationPhase durum makinesi, çift gönderim koruması, tekrar dene), maliyet sınırları. Gemini modeli, prompt, Remote Config parametresi, App Check, mikrofon / konuşma tanıma / TTS ya da konuşma akışı yazarken veya değiştirirken kullan (AI, Gemini, prompt, model, ses, mikrofon, konuşma; LLM, speech, TTS, voice, turn).
---

# SpeakDaily — AI ve Ses Katmanı

Bu skill `speakdaily-flutter` çekirdeğinin parçasıdır; çekirdek kurallar her zaman geçerlidir. Servis yazımı için `speakdaily-data`, cubit için `speakdaily-state-cubit` de yüklenir.

**Kapsam:** § 20.1 (ses), § 20.2 (Gemini ve prompt), § 20.3 (Remote Config), § 20.4 (App Check ve demo modu), § 20.5 (tur motoru), § 20.6 (maliyet).

---

## 20.1 SpeechService — Konuşma Tanıma ve Seslendirme

- Arayüz: `lib/product/services/speech/speech_service.dart`; uygulama: `lib/product/services/speech/device_speech_service.dart`. `SpeechToText()` ve `FlutterTts()` yalnızca uygulamada kurulur (kural: `voice-plugin-outside-services`).
- **İkisi asla aynı anda çalışmaz:** `listen` seslendirmeyi durdurur, `speak` dinlemeyi durdurur. Böylece uygulama kendi sesini duymaz.
- `speak` seslendirme bitene kadar bekler; tur motoru buna dayanır.
- **Gemini sesi (canlı mod):** AI cevapları önce `VoiceService` (`lib/product/services/ai/voice_service.dart`, uygulaması `gemini_voice_service.dart`) ile Gemini TTS modelinden parça parça (`generateContentStream`) alınır ve `PcmAudioPlayer` (`lib/product/services/speech/pcm_audio_player.dart`, `flutter_soloud`) ile 24 kHz mono PCM olarak çalınır. Okuma tarzı `ConversationPrompts.speech`'tedir. Ses çalmaya başlamadan hata olursa (kota, ağ, çalıcı hatası, `AppDurations.voiceChunkTimeout` boyunca parça gelmemesi) hata raporlanır ve **cihaz sesine düşülür**; ses başladıktan sonraki hatada cümle baştan okunmaz. Çalıcı `VoicePlayer` arayüzündedir, testte sahtesi verilir. `stopSpeaking` / `listen` her iki sesi de durdurur. Demo modunda ve Remote Config'te model `device` ise yalnızca cihaz sesi kullanılır. Web'de `web/index.html` `init_soloud.js`'i yükler.
- Konuşma tanıma dili `AppSpeechConstants.speechLocaleId` (`en_US`, alt çizgili), seslendirme dili `AppSpeechConstants.ttsLanguage` (`en-US`).
- **Cihaz sesi (yedek):** cihaz dili Türkçe olsa bile seslendirme her zaman en kaliteli İngilizce sesle yapılır. `VoiceSelector` (`lib/product/services/speech/voice_selector.dart`) önce `en-US`, sonra diğer `en-*` sesleri değerlendirir, adında `AppSpeechConstants.ttsPreferredVoiceHints` geçenleri (natural, neural, online, network, google…) ve iOS'ta `enhanced` kaliteyi öne alır; Türkçe sese asla düşmez. Web'de ses listesi geç yüklendiği için `AppSpeechConstants.ttsVoiceLoadAttempts` kez denenir. Seçim başarısızsa hata raporlanır, varsayılan sesle devam edilir; konuşma tanıma etkilenmez.
- Mikrofon seviyesi platforma göre farklı aralıktadır; `SoundLevelNormalizer` gözlenen en düşük / yüksek değere göre 0..1'e çevirir. Sonuç `ValueListenable<double> soundLevel` olarak verilir ve **state'e yazılmaz** (§ 4.3.1).
- Dinleme sessizlikte (`AppDurations.speechPause`) ya da süre dolunca (`AppDurations.speechListenLimit`) kendiliğinden biter; kesin sonuç gelmeden biterse `onDone` çağrılır ve cubit ara metni gönderir ya da sırayı kullanıcıya geri verir.
- Konuşma tanıma yoksa (emülatör, desteklenmeyen tarayıcı) uygulama klavyeyle devam eder; `ConversationError.speechUnavailable` gösterilir.
- Mikrofona ulaşılamıyorsa (izin kapalı, mikrofon yok) `ConversationError.microphoneUnavailable` gösterilir ve "tekrar dene" yeniden dinler. Eklentinin platforma göre değişen hata kodları yalnızca `SpeechErrorMapper`'da (`lib/product/services/speech/speech_error_mapper.dart`) çevrilir; sessizlik (`no-speech`) hata sayılmaz. Başarısız `initialize` önbelleğe alınmaz, bir sonraki dinlemede yeniden denenir.

## 20.2 Gemini ve Prompt Kuralları

- Model yalnızca `lib/product/services/ai/` altında kurulur (kural: `generative-model-outside-ai`). Arayüz `ConversationAiService`; her oturum `DIManager.createConversationAi()` ile **yeni** bir örnek alır (sohbet bağlamı oturuma özeldir).
- İki model örneği vardır:
  - **Sohbet partneri:** `systemInstruction` = `ConversationPrompts.partnerRules`, sıcaklık `AppAiConstants.partnerTemperature`, düşünme seviyesi Remote Config'ten (varsayılan `low`). Her tur sesli beklendiği için düşünme kısılır.
  - **Rapor koçu:** `systemInstruction` = `ConversationPrompts.coachRules`, `responseMimeType: 'application/json'` + `responseSchema: ConversationPrompts.feedbackSchema`. Düşünme modelin varsayılanında kalır (doğruluk > hız). JSON'u regex ile temizlemek **yasak**; şema zorunlu.
- **Açılış:** senaryo tarifi gizli bir kullanıcı mesajı olarak gönderilir (`ConversationPrompts.opening`), dönen cevap AI'ın ilk cümlesidir ve ekranda gösterilir. Tarif ekranda gösterilmez.
- **Prompt metinleri İngilizcedir** ve lokalize edilmez; açıklamalar / anlamlar Türkçe istenir (rapor). Prompt'lar yalnızca `lib/product/services/ai/conversation_prompts.dart`'ta durur.
- Partner kuralları: rolde kal, seviyeye uygun dil, cevap 1–3 kısa cümle (sesli okunacak), tek soru sor, konuşma sırasında düzeltme yapma, markdown / emoji / liste yok.
- Koç kuralları: yalnızca öğrencinin satırlarını analiz et, uydurma hata yok, hata yoksa boş liste, liste başına en fazla 5 öğe.
- **Süre sınırı ve yedek model:** her istek `ModelFallback` (`lib/product/services/ai/model_fallback.dart`) üzerinden gider. Ana model `AppDurations.chatReplyTimeout` / `AppDurations.feedbackTimeout` içinde cevap vermez ya da hata verirse hata raporlanır, aynı istek yedek modele gönderilir ve oturumda çalışan modelle devam edilir. Yapılandırma hatalarında (geçersiz anahtar gibi) yedeğe geçilmez.
- **SDK'nın `ChatSession`'ı kullanılmaz:** cevap vermeyen istek bitene kadar oturumu kilitler, tekrar deneme de takılır. Geçmiş serviste tutulur; tur yalnızca cevap gelince geçmişe eklenir.
- Boş cevap `ConversationError.emptyReply` fırlatır; SDK hataları sarılmadan fırlatılır, `ErrorMessageMapper` çevirir.

## 20.3 Remote Config — Model Ayarları

Model adı koda gömülmez; `RemoteConfigService` (`lib/product/services/config/remote_config_service.dart`) açılışta önceki indirilen değerleri etkinleştirir, yenilerini arka planda indirir (değişiklik bir sonraki açılışta geçerli olur).

| Parametre | Varsayılan | Anlam |
|---|---|---|
| `gemini_chat_model` | `AppAiConstants.defaultChatModel` | Sohbet modeli (hız öncelikli) |
| `gemini_feedback_model` | `AppAiConstants.defaultFeedbackModel` | Rapor modeli |
| `gemini_fallback_model` | `AppAiConstants.defaultFallbackModel` | Yedek model; ana modellerden **farklı** seçilir, yoksa yedek kalmaz. Ana modelle aynıysa diğer model (rapor / sohbet) yedek olur |
| `gemini_chat_thinking_level` | `AppAiConstants.defaultChatThinkingLevel` | `minimal` / `low` / `medium` / `high` / `default` |
| `gemini_tts_model` | `AppAiConstants.defaultVoiceModel` | AI cevaplarını seslendiren TTS modeli; `device` = cihaz sesi |
| `gemini_tts_voice` | `AppAiConstants.defaultVoiceName` | Gemini ses adı (`Kore`, `Aoede`, `Puck`, `Charon`…) |

- Parametre adları `RemoteConfigKey` enum'unda; değerler `ModelSettingsModel`'e çevrilir. Tanınmayan düşünme seviyesi `null` (modelin varsayılanı) olur.
- Sunucu tarafı şablon kod olarak `remoteconfig.template.json`'dadır ve `firebase deploy --only remoteconfig` ile yayınlanır. Yeni parametre eklenince **üç yer** birlikte güncellenir: `RemoteConfigKey`, şablon dosyası, bu tablo.
- Bir model kapatılacaksa (Firebase model listesindeki kapanma tarihi) uygulama sürümü çıkarmadan Remote Config'ten değiştirilir. Varsayılan sabit yalnızca Remote Config'e ulaşılamazsa kullanılır.

## 20.4 App Check ve Demo Modu

- **2 Kasım 2026'dan itibaren Firebase AI Logic App Check olmadan çalışmaz.** App Check `FirebaseInitializer`'da (`lib/product/init/firebase/firebase_initializer.dart`) Gemini'den önce etkinleştirilir.

| Platform | Debug | Release |
|---|---|---|
| Android | `AndroidDebugProvider` | `AndroidPlayIntegrityProvider` |
| iOS | `AppleDebugProvider` | `AppleAppAttestWithDeviceCheckFallbackProvider` |
| Web | `WebDebugProvider` | `ReCaptchaEnterpriseProvider(AppEnvironment.recaptchaSiteKey)` |

- Klasik reCAPTCHA v3 kullanımdan kalktı; web için **reCAPTCHA Enterprise** (Google Cloud Fraud Defense) anahtarı kullanılır. Anahtar yalnızca yayın alan adlarını içerir, `localhost` eklenmez (geliştirmede debug sağlayıcı çalışır).

- Debug token `config/app_check.local.json`'da durur (gitignore'da, örneği `config/app_check.example.json`) ve `flutter run --dart-define-from-file=config/app_check.local.json` ile verilir (`AppEnvironment.appCheckDebugToken`). Token Firebase Console → App Check → *Manage debug tokens*'a kaydedilir. Token koda, skill'e ya da commit'e **yazılmaz**.
- `AppBootstrapper.prepare()` bir `AppRuntime` döndürür. Canlı mod için Firebase başlamalı ve App Check etkinleşmelidir; aksi halde uygulama **demo moduna** düşer ve nedeni `DemoReason` ile kullanıcıya gösterilir:
  - `firebaseNotConfigured` — `flutterfire configure` çalıştırılmamış
  - `webAppCheckKeyMissing` — web release derlemesinde reCAPTCHA anahtarı yok
  - `appCheckFailed` — App Check etkinleştirilemedi
- Demo modunda `DemoConversationAiService` sabit cevaplar verir, `Local*Service`'ler bellekte tutar. Arayüz ve akış birebir aynıdır.

## 20.5 Tur Motoru — ConversationPhase

`ConversationCubit` sırayla konuşmayı yönetir. Yükleme alanları `ViewStatus`, tur sırası `ConversationPhase`'tir:

```
status: loading ──(açılış cevabı)──▶ success
phase:  idle ──mikrofon──▶ listening ──kesin sonuç / sessizlik──▶ thinking ──cevap──▶ speaking ──bitti──▶ idle
                                      └─ boş ──▶ idle             └─ hata ──▶ idle + errorMessage + pendingRetryText
reportStatus: initial ──bitir──▶ loading ──▶ success (rapor sheet'i) / failure
```

Kurallar:
- Mikrofon butonu duruma göre: `idle` → dinlemeye başla, `listening` → dinlemeyi bitir, `speaking` → sözü kes (seslendirmeyi durdur, `idle`).
- **Çift gönderim yok:** `thinking` sırasında yeni tur kabul edilmez; aynı dinlemeden gelen kesin sonuç ve `onDone` yalnızca bir kez gönderilir.
- **Başarısız tur silinmez:** kullanıcının turu listede kalır, metin `pendingRetryText`'te tutulur; `retry()` yeniden konuşturmadan aynı metni gönderir.
- Kullanıcı metni `AppConstants.maxUserTextLength` ile kırpılır; tur sayısı `AppConstants.maxUserTurnsPerSession`'a ulaşınca oturum otomatik biter.
- Kayıt işleri cubit'ten ayrı `ConversationRecorder`'dadır (`lib/features/conversation/cubit/conversation_recorder.dart`). Oturumun açılması ve turlar Firestore'a **best-effort** yazılır (beklenmez, hata raporlanır, akış durmaz). Oturumun tamamlanması ve ilerleme kaydı (`complete`) ise `await` edilir; kayıt başarısızsa rapor yine gösterilir, `saveStatus` başarısız olur ve `AppSnackBar.error` ile bildirilir.
- Ses işleri `ConversationVoice`'tadır (`lib/features/conversation/cubit/conversation_voice.dart`): hazırlama, seslendirme ve susturma best-effort'tur (hata raporlanır, tur sürer); dinleme hataları cubit'e gider.
- Konuşma başladıktan sonra geri çıkmak onay ister (`LeaveSessionSheet`: bitir ve raporu gör / kaydetmeden çık / devam et); `PopScope` sistem geri tuşunu da kapsar. Rapor hazır olunca açık onay sheet'i kapatılır.
- Kullanıcı hiç konuşmadan bitirirse rapor istenmez, ekran `pop(false)` ile kapanır.

## 20.6 Maliyet ve Kota

- Oturum başına tur sınırı ve metin uzunluğu `AppConstants`'ta; değiştirmek iş kararıdır, PR'da gerekçelendirilir.
- Rapor yalnızca oturum bitince ve en az bir kullanıcı turu varsa istenir.
- Firebase AI Logic'te kullanıcı başına istek sınırı Console'dan düşük tutulur (bkz. `KURULUM.md`).

---

## Tarifler

### T1. Yeni senaryo
1. `ScenarioCatalog`'a `ScenarioModel` ekle: `id`, `titleKey` / `subtitleKey` (`scenario_<ad>Title` / `scenario_<ad>Subtitle` anahtarları), `aiBrief` (İngilizce, rol + bağlam), `level`, `minutes`, `visual`.
2. Gerekirse `ScenarioVisual` enum'una ikon + gradyan ekle.
3. TR + EN başlık / alt başlık, `rps lang`.

### T2. Prompt değişikliği
1. Yalnızca `conversation_prompts.dart`'ta.
2. Rapor şeması değiştiyse `SessionFeedbackModel` alanlarını ve `test/product/session_feedback_model_test.dart`'ı birlikte güncelle.
3. Demo servisinin örnek raporunu da yeni alanlara uydur.

### T3. Model değiştirmek
1. Önce Firebase Console → Remote Config'te `gemini_chat_model` / `gemini_feedback_model` değerini değiştir (sürüm gerekmez).
2. Kalıcı değişiklikse `AppAiConstants.defaultChatModel` / `AppAiConstants.defaultFeedbackModel`'i güncelle ve bu skill'deki tabloyu kontrol et.

### T4. Yeni ses davranışı
1. Önce `SpeechService` arayüzüne ekle, `DeviceSpeechService`'te uygula, testlerdeki sahte servise ekle.
2. Dinleme ve seslendirmenin aynı anda çalışmadığını koru.
