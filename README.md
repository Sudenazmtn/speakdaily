<div align="center">

<img src="web/icons/Icon-512.png" alt="SpeakDaily logosu" width="112">

# SpeakDaily

**Her gün birkaç dakika, gerçek konuşmalarla İngilizce.**

Türkçe konuşanlar için yapay zekâ destekli, sesli İngilizce konuşma pratiği.

Flutter · Firebase · Gemini — iOS, Android ve web

</div>

## Ekranlar

| Karşılama | Ana sayfa | Konuşma | Oturum raporu |
|:---:|:---:|:---:|:---:|
| <img src="docs/images/welcome.png" alt="Örnek bir konuşma ve düzeltme gösteren karşılama ekranı" width="180"> | <img src="docs/images/home.png" alt="Günlük hedef, seri ve senaryoların olduğu ana sayfa" width="180"> | <img src="docs/images/conversation.png" alt="Kullanıcıyı dinleyen AI partnerle konuşma ekranı" width="180"> | <img src="docs/images/report.png" alt="Dil bilgisi, doğal ifade ve kelimeleri gösteren oturum raporu" width="180"> |

<sub>Görseller uygulamanın gerçek ekranlarıdır; içindeki kişi ve konuşmalar örnektir.</sub>

## Neler yapıyor?

- **Sesli konuşma:** Bir senaryo seç, AI partnerle sırayla konuş. Mikrofon kullanamıyorsan yazarak devam et.
- **Dört senaryo:** Kafede sipariş (A2), iş görüşmesi (B2), yeni biriyle tanışma (B1) ve havalimanı (B1).
- **Doğal ses:** Cevaplar Gemini sesiyle okunur; bu ses kullanılamazsa cihazın İngilizce sesi devreye girer.
- **Oturum raporu:** Konuşma bitince dil bilgisi hataların, daha doğal ifadeler, yeni kelimeler ve ipuçları Türkçe açıklamalarla gelir.
- **Geçmiş konuşmalar:** Tamamladığın son 50 konuşmayı listele, raporlarını yeniden aç.
- **Günlük hedef ve seri:** Her gün 10 dakikalık hedefini ve kaç gündür ara vermediğini takip et.
- **Hesap açmadan başla:** Misafir olarak dene, sonra e-posta ya da Google ile hesap aç; ilerlemen hesabına taşınır.

## Teknoloji

| Alan | Seçim |
|---|---|
| Uygulama | Flutter (iOS, Android, web) |
| State | Cubit (`flutter_bloc`) + freezed |
| DI | `get_it` — `DIManager` |
| Routing | GoRouter + `go_router_builder` |
| Dil | `easy_localization` — TR / EN |
| AI | Firebase AI Logic + Gemini; model adları Remote Config'ten, ana model cevap vermezse yedek model |
| Konuşma tanıma | `speech_to_text` |
| Seslendirme | Gemini TTS + `flutter_soloud`; yedek olarak `flutter_tts` |
| Giriş | Firebase Auth — misafir, e-posta, Google |
| Veri | Cloud Firestore |
| Güvenlik | App Check, Firestore kuralları |
| Hata takibi | Crashlytics (`ErrorReporter`) |

## Başlarken

Dart 3.13.5 ya da üstünü içeren bir Flutter sürümü gerekir.

**1. Bağımlılıkları kur**

```bash
flutter pub get
dart pub global activate rps
```

**2. App Check token'ını ekle**

`config/app_check.example.json` dosyasını `config/app_check.local.json` adıyla kopyala ve kendi debug token'ını yaz. Bu dosya repoya girmez. Token'ı Firebase'e kaydetme adımı: [KURULUM.md](KURULUM.md).

**3. Çalıştır**

```bash
flutter run -d chrome --dart-define-from-file=config/app_check.local.json
```

Firebase başlatılamazsa uygulama **demo modunda** açılır: ekranlar ve akış aynıdır, cevaplar hazır örneklerden gelir. Nedeni ana sayfada yazar.

Yeni bir Firebase projesi, Remote Config, giriş yöntemleri ve yayın derlemeleri için: [KURULUM.md](KURULUM.md).

## Nasıl çalışıyor?

```mermaid
flowchart LR
    A[Senaryo seç] --> B[AI konuşmayı açar]
    B --> C[Sen konuş ya da yaz]
    C --> D[Gemini cevap verir]
    D --> E[Cevap seslendirilir]
    E --> C
    E --> F[Bitir]
    F --> G[Rapor ve ilerleme kaydı]
```

Dinleme ve seslendirme hiçbir zaman aynı anda çalışmaz; böylece uygulama kendi sesini duymaz. Bir oturum en fazla 20 turdur.

## Mimari

```
lib/
├── features/
│   ├── splash/            # Açılış ekranı (servisler hazırlanırken)
│   ├── auth/              # Karşılama, giriş, kayıt, şifre sıfırlama
│   ├── account/           # Misafirden hesaba geçiş, çıkış
│   ├── home/              # Günlük hedef, seri, senaryolar
│   ├── conversation/      # Tur motoru (ConversationCubit) + animasyonlu ekran
│   ├── history/           # Geçmiş konuşmalar ve raporları
│   └── session_report/    # Oturum raporu (sheet)
└── product/
    ├── components/        # Ortak UI: AppButton, AppSheet, GlassCard, AuroraBackground…
    ├── init/              # bootstrap, DI, Firebase + App Check, router, tema, lokalizasyon
    ├── models/            # freezed modeller
    ├── services/          # ai/, auth/, config/, progress/, session/, speech/
    └── utils/             # token'lar, enum'lar, hata katmanı, yardımcılar
```

Ekran dosyaları yalnızca düzeni kurar. Durum ve servis çağrıları cubit'lerde, form ve sayfa akışları `mixin/` altında, sabit değerler `lib/product/utils/constants/` içindedir.

Önemli dosyalar:

- `lib/features/conversation/cubit/conversation_cubit.dart` — sırayla konuşma durum makinesi
- `lib/product/services/ai/conversation_prompts.dart` — tüm prompt'lar ve rapor şeması
- `lib/product/services/ai/gemini_voice_service.dart` — cevapların Gemini ile seslendirilmesi
- `lib/product/init/di/service_registration.dart` — demo / canlı mod servis seçimi
- `lib/product/init/router/auth_redirect.dart` — oturuma göre yönlendirme
- `lib/product/init/data/scenario_catalog.dart` — senaryolar

## Kurallar ve kontroller

Kodlama kuralları `.claude/skills/` altındaki SpeakDaily skill'lerindedir; çekirdek: [`speakdaily-flutter`](.claude/skills/speakdaily-flutter/SKILL.md). Kısaca: yorum yok, magic number yok (token), dosya ≤ 300 satır, dosya başına bir public widget, ekran dosyasında iş mantığı yok, her async cubit metodu hatayı raporlar, görünen her metin `LocaleKeys` ile TR + EN.

| Komut | Ne zaman |
|---|---|
| `rps gen` | Model, state ya da route değişince |
| `rps lang` | Çeviri dosyaları değişince |
| `rps rules` | Kural denetleyicisini (`tools/rules/`) tüm `lib/` üzerinde çalıştırmak için |

PR öncesi:

```bash
dart fix --apply lib && dart format lib test tools
flutter analyze
flutter test
rps rules
```

Yalnızca değişen satırları denetlemek için:

```bash
dart run tools/rules/check_rules.dart --base origin/main
```
