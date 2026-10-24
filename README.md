# SpeakDaily

Türkçe konuşanlar için yapay zekâ destekli, sesli İngilizce konuşma pratiği. Kullanıcı bir senaryo seçer (kafede sipariş, iş görüşmesi, tanışma, havalimanı), AI partnerle sırayla konuşur ve oturum sonunda dil bilgisi, daha doğal ifadeler ve yeni kelimelerden oluşan bir rapor alır.

## Teknoloji

| Alan | Seçim |
|---|---|
| Uygulama | Flutter (iOS, Android, web) |
| State | Cubit (`flutter_bloc`) + freezed |
| DI | `get_it` — `DIManager` |
| Routing | GoRouter + `go_router_builder` |
| Dil | `easy_localization` — TR / EN |
| AI | Firebase AI Logic + Gemini (model adı Remote Config'ten) |
| Ses | `speech_to_text` + `flutter_tts` |
| Veri | Firestore + anonim Auth |
| Güvenlik | App Check, Firestore kuralları |
| Hata | Crashlytics (`ErrorReporter`) |

## Başlarken

```bash
flutter pub get
dart pub global activate rps
rps gen
flutter run -d chrome
```

Firebase bağlı değilse uygulama **demo modunda** açılır. Firebase, Remote Config ve App Check kurulumu: [KURULUM.md](KURULUM.md).

## Mimari

```
lib/
├── features/
│   ├── home/              # Günlük hedef, seri, senaryolar
│   ├── conversation/      # Tur motoru (ConversationCubit) + animasyonlu ekran
│   └── session_report/    # Oturum raporu (sheet)
└── product/
    ├── components/        # Ortak UI: AppButton, AppSheet, GlassCard, AuroraBackground…
    ├── init/              # bootstrap, DI, Firebase + App Check, router, tema, lokalizasyon
    ├── models/            # freezed modeller
    ├── services/          # ai/, speech/, session/, progress/ (Firestore + demo uygulamaları)
    └── utils/             # token'lar, enum'lar, hata katmanı, yardımcılar
```

Önemli dosyalar:

- `lib/features/conversation/cubit/conversation_cubit.dart` — sırayla konuşma durum makinesi
- `lib/product/services/ai/conversation_prompts.dart` — tüm prompt'lar ve rapor şeması
- `lib/product/init/di/service_registration.dart` — demo / canlı mod servis seçimi
- `lib/product/utils/constants/` — design token'ları ve animasyon spec'leri

## Kurallar ve Kontroller

Kodlama kuralları `.claude/skills/` altındaki SpeakDaily skill'lerindedir; çekirdek: `.claude/skills/speakdaily-flutter/SKILL.md`. Kısaca: yorum yok, magic number yok (token), dosya ≤ 300 satır, dosya başına bir public widget, her async cubit metodu hatayı raporlar, görünen her metin `LocaleKeys` ile TR + EN.

PR öncesi:

```bash
dart fix --apply lib && dart format lib test tools
flutter analyze
flutter test
rps rules
```

`rps rules` kural denetleyicisini (`tools/rules/`) tüm `lib/` üzerinde çalıştırır; yalnızca değişen satırlar için:

```bash
dart run tools/rules/check_rules.dart --base origin/main
```
