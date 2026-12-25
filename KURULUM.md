# SpeakDaily — Kurulum

Firebase projesi: **`speakdaily-1ab3`** ([Console](https://console.firebase.google.com/project/speakdaily-1ab3/overview)). Android, iOS ve web uygulamaları kayıtlı; `lib/firebase_options.dart` ve `android/app/google-services.json` üretildi.

Firebase'e ulaşılamazsa ya da App Check etkinleşmezse uygulama **demo modunda** açılır ve nedenini ana sayfada gösterir.

## 1. Çalıştır

```bash
flutter pub get
dart pub global activate rps
flutter run -d chrome --dart-define-from-file=config/app_check.local.json
```

`config/app_check.local.json` App Check debug token'ını içerir ve **repoya girmez** (`.gitignore`). Yeni bir bilgisayarda `config/app_check.example.json`'ı bu adla kopyalayıp `APP_CHECK_DEBUG_TOKEN` alanına kendi token'ını yaz; token'ı Firebase'e kaydetmek için bkz. § 3, App Check. Üretilen kod (`*.freezed.dart`, `*.g.dart`) repodadır; `rps gen` yalnızca model, state ya da route değişince gerekir.

Mikrofon için gerçek bir telefon ya da Chrome kullan; emülatörlerde konuşma tanıma çoğu zaman çalışmaz. Konuşma tanıma yoksa ya da mikrofona izin verilmezse uygulama nedenini gösterir; klavyeyle devam edebilirsin.

## 2. CLI ile yapılanlar (tekrar gerekirse)

```bash
firebase use speakdaily-1ab3
firebase deploy --only firestore:rules      # firestore.rules
firebase deploy --only remoteconfig         # remoteconfig.template.json
```

- **Remote Config** parametreleri `remoteconfig.template.json` dosyasında kod olarak tutulur. Model değiştirmek için dosyayı düzenle ve `firebase deploy --only remoteconfig` çalıştır (ya da Console'dan değiştir). Değişiklik uygulamanın bir sonraki açılışında geçerli olur.

  | Parametre | Varsayılan |
  |---|---|
  | `gemini_chat_model` | `gemini-3.5-flash-lite` |
  | `gemini_feedback_model` | `gemini-3.5-flash-lite` |
  | `gemini_fallback_model` | `gemini-3.5-flash` (ana model cevap vermezse; ana modelle aynıysa diğer model yedek olur) |
  | `gemini_chat_thinking_level` | `low` |
  | `gemini_tts_model` | `gemini-3.1-flash-tts-preview` (`device` yazılırsa cihaz sesi) |
  | `gemini_tts_voice` | `Kore` |

- **Firestore** veritabanı `(default)`, konum `nam5`.
- **Android debug SHA-1 / SHA-256** parmak izleri Android uygulamasına eklendi. Release imzası oluşturunca onunkini de ekle:
  ```bash
  firebase apps:android:sha:create 1:176760555889:android:d6e67d7212c35429290ed0 <SHA-256>
  ```

## 3. Console'da yapılacaklar

1. **AI Logic** → *Get started* → **Gemini Developer API** sağlayıcısını seç ve etkinleştir (Spark planında çalışır). Ardından *Settings* → kullanıcı başına istek sınırını düşük tut.
2. **Authentication** → *Sign-in method* sekmesinde üç sağlayıcıyı etkinleştir:
   - **Anonymous**: "Hemen başla" (misafir) için.
   - **Email/Password**: e-posta ile kayıt ve giriş için. "Email link" kapalı kalabilir.
   - **Google**: proje destek e-postasını seç ve kaydet. Ardından Android yapılandırmasını tazele (Google istemci kimliği `google-services.json`'a girsin):
     ```bash
     dart pub global run flutterfire_cli:flutterfire configure --project=speakdaily-1ab3 --platforms=android,ios,web --android-package-name=com.speakdaily.speakdaily --ios-bundle-id=com.speakdaily.speakdaily --yes
     ```
   - *Settings → Authorized domains*: `localhost` varsayılan olarak ekli; yayına çıkınca kendi alan adını ekle.
   - iOS'ta Google girişi: istemci kimliği `firebase_options.dart`'taki `iosClientId`'den okunur; ters çevrilmiş hali (`com.googleusercontent.apps.…`) `ios/Runner/Info.plist` içinde URL scheme olarak ekli. iOS istemcisi değişirse ikisini birlikte güncelle.
3. **App Check** — 2 Kasım 2026'dan itibaren AI Logic için zorunlu:
   - *Apps* sekmesinde her uygulamayı kaydet:
     - Android → **Play Integrity**
     - iOS → **App Attest** (bunun için Apple Team ID gerekir)
     - Web → **reCAPTCHA Enterprise** (klasik v3 kullanımdan kalktı): [Google Cloud → Fraud Defense](https://console.cloud.google.com/security/recaptcha?project=speakdaily-1ab3) sayfasında API'yi etkinleştir, **Web** türünde, puan tabanlı ("checkbox challenge" kapalı) bir anahtar oluştur. Alan adları: `speakdaily-1ab3.web.app` ve `speakdaily-1ab3.firebaseapp.com`. `localhost` ekleme; geliştirmede debug token kullanılır. Anahtarı App Check'te web uygulamasını **reCAPTCHA Enterprise** ile kaydederken gir.
   - Her uygulamanın menüsünden **Manage debug tokens** → `config/app_check.local.json` içindeki token'ı ekle.
   - Uygulama canlı modda sorunsuz çalıştıktan sonra **APIs → Firebase AI Logic → Enforce**'u aç.
4. **Crashlytics** → etkinleştir (mobil; debug derlemede toplama kapalıdır).

## 4. Release derlemeleri

```bash
flutter build web --dart-define=RECAPTCHA_SITE_KEY=<reCAPTCHA-Enterprise-anahtarı>
flutter build apk
```

Web release derlemesi reCAPTCHA anahtarı olmadan canlı moda geçmez. Release derlemede debug token kullanılmaz; Play Integrity / App Attest / reCAPTCHA devreye girer.

## Notlar

- **Seslendirme:** AI cevapları Gemini TTS ile seslendirilir. Ücretsiz (Spark) planda TTS kotası dakikada birkaç istekle sınırlıdır; kota dolunca uygulama cihaz sesine düşer. Gerçek kullanıcılara açmadan önce projeyi **Blaze** planına geçir.

- Uygulamada **Gemini API anahtarı yok**. Erişim Firebase AI Logic proxy'si ve App Check ile korunur. `firebase_options.dart` içindeki Firebase anahtarı bir şifre değil, proje kimliğidir. Google Cloud Console'da bu anahtarı paket adı / alan adıyla sınırlamak iyi olur.
- iOS: Firebase SDK güncel sürümlerde iOS 15+ ister. `ios/Podfile` ilk iOS derlemesinde oluşur; gerekirse içinde `platform :ios, '15.0'` ayarla.
- Oturum sınırı (20 tur), metin uzunluğu ve günlük hedef `lib/product/utils/constants/app_constants.dart` içinde; Remote Config'e ulaşılamazsa kullanılan varsayılan modeller `lib/product/utils/constants/app_ai_constants.dart` içinde.
- Kodlama kuralları `.claude/skills/` altındaki SpeakDaily skill'lerindedir; özet için [`README.md`](README.md).
