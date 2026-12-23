# SpeakDaily — Proje Rehberi

> Bu dosya SpeakDaily Flutter projesinin kısa kimlik kartıdır. Kodlama kuralları `.claude/skills/` altındaki SpeakDaily skill'lerindedir: çekirdek ve skill haritası [`skills/speakdaily-flutter/SKILL.md`](skills/speakdaily-flutter/SKILL.md); konuya göre `speakdaily-state-cubit`, `speakdaily-ui`, `speakdaily-data`, `speakdaily-ai-voice`, `speakdaily-rules-ci`; review için `speakdaily-pr-check`.

---

## Proje Bilgisi

- **Domain:** Türkçe konuşanlar için yapay zekâ destekli, sesli İngilizce konuşma pratiği. Kullanıcı misafir olarak başlar ya da hesapla girer (misafir ilerlemesi hesaba taşınır), bir senaryo seçer, AI partnerle sırayla (turn-based) konuşur, oturum sonunda dil bilgisi / doğal ifade / kelime raporu alır.
- **Platform:** Flutter (iOS, Android, web)
- **Backend:** Firebase (Firestore, Auth (e-posta, Google, misafir), AI Logic + Gemini, Remote Config, App Check, Crashlytics). Ayrı sunucu yok.
- **State Management:** Cubit (`flutter_bloc`) + freezed state
- **Routing:** GoRouter + `go_router_builder` (type-safe)
- **DI:** `get_it` — `DIManager` facade
- **Localization:** `easy_localization` — TR / EN, `LocaleKeys` generate edilir
- **Serialization:** `freezed` + `json_serializable`
- **Ses:** `speech_to_text` (konuşma tanıma) + `flutter_tts` (seslendirme)
- **Linter:** `very_good_analysis` + `tools/rules` kural denetleyicisi

---

## Klasör Haritası

```
lib/
├── app.dart                       # MaterialApp.router (tema, router, localization)
├── main.dart                      # Bootstrap: Firebase, DI, EasyLocalization, hata handler'ları
├── features/
│   ├── splash/                    # Açılış ekranı (servisler hazırlanırken)
│   ├── auth/                      # Karşılama, giriş, kayıt, şifre sıfırlama, global AuthCubit
│   ├── account/                   # Hesap: misafirden hesaba geçiş, çıkış
│   ├── home/                      # Ana sayfa: günlük hedef, seri, senaryolar
│   ├── conversation/              # Sesli konuşma ekranı + tur motoru (cubit)
│   └── session_report/            # Oturum sonu raporu (sheet)
└── product/
    ├── components/                # Ortak UI katmanı (AppButton, AppSheet, GlassCard…)
    ├── init/                      # bootstrap, config, data, di, firebase, localization, router, theme
    ├── models/                    # freezed modeller
    ├── services/                  # Firebase, Gemini, ses servisleri
    └── utils/                     # constants (token'lar), enums, error, extensions, formatters, helpers
```

---

## Kritik Komutlar

```bash
rps gen     # build_runner: freezed / json / route
rps lang    # LocaleKeys üretimi (ardından dart format)
rps rules   # tüm lib/ için kural denetleyicisi
flutter analyze
flutter test
flutter run -d chrome
```

İlk kurulum ve Firebase adımları: [`KURULUM.md`](../KURULUM.md).
