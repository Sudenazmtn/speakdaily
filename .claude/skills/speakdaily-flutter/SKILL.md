---
name: speakdaily-flutter
description: SpeakDaily Flutter projesinin çekirdek kodlama kuralları, çalışma akışı ve 'bitti' tanımı (analyze + test + kural denetleyicisi), skill haritası, proje yapısı, feature blueprint, 300 satır sınırı, lokalizasyon (TR/EN, LocaleKeys), isimlendirme, yorum yasağı ve kontrol listesi. SpeakDaily'de herhangi bir kod yazarken, değiştirirken, düzeltirken ya da refactor ederken kullan (feature, ekran, bug fix, çeviri, yeni dosya; feature, screen, fix, refactor, translation). Ayrıntılar için ilgili konu skill'ini de yükle: speakdaily-state-cubit, speakdaily-ui, speakdaily-data, speakdaily-ai-voice, speakdaily-rules-ci.
---

# SpeakDaily — Flutter Çekirdek Kurallar

> SpeakDaily kodlama kurallarının **tek kaynağı** SpeakDaily skill'leridir; kural değişikliği yalnızca bu skill'lerde yapılır. `very_good_analysis` linter'ı devrede; skill'ler onun üstüne mimari ve proje kuralları ekler. Makineyle denetlenebilen kurallar `tools/rules/` denetleyicisiyle çalıştırılır (§ 17.1).

## 0. Skill Haritası

Bu dosya her işte geçerli çekirdek kuralları içerir. Yaptığın işe göre ilgili skill'i **de** yükle. Bölüm numaraları skill'ler arasında ortaktır; denetleyici mesajları (ör. "§ 9A") bu numaralara atıf yapar.

| Skill | Bölümler | Ne zaman |
|---|---|---|
| `speakdaily-flutter` (bu) | § 1, 3, 4 (yapı), 4A, 14, 15, 16, 18, 19 | Her zaman |
| `speakdaily-state-cubit` | § 4.1–4.4, 6, 7 | Cubit, state, view, async akış |
| `speakdaily-ui` | § 2, 5, 8, 9, 9A, 10 | Widget, ekran, animasyon, stil, token, sheet, routing |
| `speakdaily-data` | § 11, 12, 13 | Servis, model, Firebase, DI, hata yönetimi |
| `speakdaily-ai-voice` | § 20 | Gemini, prompt, Remote Config, App Check, demo modu, konuşma tanıma / seslendirme, tur motoru |
| `speakdaily-rules-ci` | § 17, 17.1 | Kural kırıldığında, `rules-ignore`, yeni kural |
| `speakdaily-pr-check` | — | PR / branch review |

İnsanlara yönelik özet: [`README.md`](../../../README.md). Kurulum: [`KURULUM.md`](../../../KURULUM.md).

### 0.1 Çalışma Akışı ve "Bitti" Tanımı

1. **Yükle:** bu skill + işin dokunduğu alanın skill'i. Birden çok alana dokunuyorsa hepsini yükle.
2. **Örneğe bak:** yazmadan önce aynı türden mevcut bir uygulamayı oku. Referanslar: ekran kapsamlı cubit + 4 durum için `lib/features/home/`, karmaşık async akış için `lib/features/conversation/cubit/conversation_cubit.dart`, sheet için `lib/features/session_report/view/session_report_view.dart`, servis için `lib/product/services/session/firestore_session_service.dart`.
3. **Yaz:** kuralları uygula; yeni API / token / bileşen icat etmeden önce mevcut olanı ara (`grep`).
4. **Üret:** model / state / route değiştiyse `rps gen`; çeviri değiştiyse `rps lang` + `dart format lib/product/init/localization/locale_keys.g.dart`.
5. **Doğrula:**

   ```bash
   flutter analyze
   flutter test
   dart run tools/rules/check_rules.dart --all --baseline tools/rules/baseline.json
   ```

   Üçü de temiz olmadan iş bitmiş sayılmaz. Kural kırıldıysa önce kodu düzelt; istisna gerekiyorsa `speakdaily-rules-ci`.
6. **Raporla:** ne değişti, hangi komutlar geçti, neyi **doğrulamadın** (ör. gerçek cihazda mikrofon, gerçek Gemini, Google girişi) ve elle denenmesi gereken akışlar (karşılama → misafir / giriş / kayıt; ana sayfa → senaryo → sesli tur → yazılı tur → bitir → rapor; hesap → misafirden hesaba geçiş → çıkış; demo modu + Firebase'li mod).

Görev bir API'yi, token'ı ya da dosyayı yeniden adlandırıyor veya siliyorsa skill'lerdeki atıfları da güncelle: `skill-drift` kuralı skill ve README'de anılan `App*.üye`, `DIManager.*`, `LocaleKeys.*` atıflarının ve `lib/…` yollarının gerçekten var olduğunu denetler.

---

## 1. Proje Kimliği ve Stack

| Alan | Değer |
|------|-------|
| Proje | SpeakDaily — AI destekli sesli İngilizce konuşma pratiği |
| Platform | Flutter (iOS, Android, web) |
| Backend | Firebase: Firestore, Auth (e-posta, Google, misafir = anonim), AI Logic (Gemini Developer API), Remote Config, App Check, Crashlytics |
| State Management | Cubit (`flutter_bloc`) + freezed state |
| DI | `get_it` — `DIManager` facade |
| Routing | GoRouter + `go_router_builder` (type-safe) |
| Localization | `easy_localization` — TR (referans) / EN |
| Serialization | freezed + `json_serializable` |
| Ses | `speech_to_text` + `flutter_tts`, `SpeechService` arayüzünün arkasında |
| Hata raporlama | `ErrorReporter` arayüzü → Crashlytics (mobil), konsol (web / demo) |
| Linter | `very_good_analysis` |
| Tema | Yalnızca koyu tema; lacivert zemin, mor–mavi neon vurgular |
| Code Generation | `rps gen` (= `dart run build_runner build --delete-conflicting-outputs`) |

---

## 3. Klasör Yapısı

```
lib/
├── app.dart                       # MaterialApp.router
├── main.dart                      # runZonedGuarded + bootstrap + global error handler'lar
├── features/
│   ├── splash/                    # Açılış ekranı (servisler hazırlanırken)
│   ├── auth/                      # Karşılama, giriş, kayıt, şifre sıfırlama + global AuthCubit
│   ├── account/                   # Hesap ekranı (misafir → hesap, çıkış)
│   ├── home/
│   ├── conversation/
│   └── session_report/
└── product/
    ├── components/                # Ortak UI katmanı (§ 9A)
    │   ├── animation/             # FadeSlideIn
    │   ├── avatar/                # AccountAvatar, AssistantAvatar
    │   ├── background/            # AuroraBackground
    │   ├── brand/                 # BrandMark
    │   ├── button/                # AppButton, AppIconButton
    │   ├── card/                  # GlassCard
    │   ├── chat/                  # ChatBubble
    │   ├── chip/                  # AppChip
    │   ├── feedback/              # AppSnackBar, AppLoadingIndicator, ErrorRetry
    │   ├── icon/                  # ScenarioIcon
    │   ├── progress/              # GoalRing
    │   └── sheet/                 # AppSheet
    ├── init/
    │   ├── bootstrap/             # AppBootstrapper
    │   ├── config/                # AppEnvironment (dart-define), AppRuntime (demo / canlı)
    │   ├── data/                  # ScenarioCatalog, ScenarioIds, DemoContent
    │   ├── di/                    # DIManager (get_it)
    │   ├── firebase/              # FirebaseInitializer (Firebase + App Check)
    │   ├── localization/          # LocalizationManager + locale_keys.g.dart
    │   ├── router/                # AppRouter, app_routes.dart (+ .g.dart), AppPage, AuthRedirect
    │   └── theme/                 # AppTheme, AppTextTheme
    ├── models/                    # freezed modeller
    ├── services/                  # ai/, auth/, config/ (Remote Config), progress/, session/, speech/
    └── utils/
        ├── constants/             # Design token'ları + AppConstants (§ 8)
        ├── converters/            # FirebaseModelHelper
        ├── enums/                 # ViewStatus, ConversationPhase, Collections…
        ├── error/                 # ErrorReporter, ErrorMessageMapper, ConversationException
        ├── extensions/            # color_ext, context_ext, string_ext
        ├── formatters/            # DayKey
        ├── helpers/               # appMessengerKey, StreakCalculator
        └── validators/            # AuthValidators

tools/rules/                       # Kural denetleyicisi (§ 17.1)
test/                              # Birim ve cubit testleri (§ 18)
```

---

## 4. Feature Blueprint

```
features/<name>/
├── cubit/
│   ├── <name>_cubit.dart
│   └── <name>_state.dart            # freezed + ViewStatus
├── view/
│   └── <name>_view.dart             # Public view = provider kabuğu (§ 4.3.1)
├── widget/                           # Dosya başına 1 public widget (§ 5)
└── mixin/                            # Form controller'ları, sayfa / sheet akışı (§ 6)
```

Yalnızca gösterim yapan feature'larda (ör. `session_report`) `cubit/` olmayabilir. State, cubit ve view kuralları (§ 4.1–4.4): `speakdaily-state-cubit`.

---

## 4A. Dosya Boyutu — 300 Satır Sınırı

`lib/` altındaki elle yazılmış her `.dart` dosyası **en fazla 300 satır** olur; hedef ≤ 250. Ölçüm `dart format` sonrası fiziksel satır sayısıdır. Generated dosyalar (`*.g.dart`, `*.freezed.dart`, `locale_keys.g.dart`, `firebase_options.dart`) hariçtir.

| Dosya tipi | Bölme yolu |
|------------|-----------|
| View | Ekran bölümleri `widget/` altında ayrı public widget'lara |
| Animasyonlu widget | Widget (ticker, durum) ile `CustomPainter` ayrı dosyalarda (`ai_orb.dart` + `ai_orb_painter.dart`) |
| Cubit | Ekran başına cubit; yardımcı saf mantık `utils/helpers/`'a (ör. `StreakCalculator`) |
| Service | Sorumluluğa göre; arayüz + uygulama ayrı dosyalarda |
| Constants | Konuya göre ayrı dosyalar (`app_orb_specs.dart`, `app_wave_specs.dart`…) |

**Yasak kaçış yolları:** `part` / `part of` ile bölmek (generated dosyalar ve `app_routes.dart` hariç), satır sıkıştırmak, `// ignore: lines_longer_than_80_chars`.

---

## 14. Localization

```dart
// ❌ YASAK
Text('Bugün ne konuşalım?')

// ✅ DOĞRU
Text(LocaleKeys.home_title.tr())
```

- Kullanıcıya görünen her metin `LocaleKeys` ile yazılır ve **TR ve EN'in ikisine de** eklenir. Referans dil Türkçedir.
- Log mesajları, `ErrorReporter` reason'ları ve **AI'a giden prompt metinleri** lokalize edilmez (prompt'lar İngilizcedir, § 20.2).
- Marka adı (`SpeakDaily`) literal kalabilir.

### 14.1 Anahtar İsimlendirme: `feature_camelCaseField`

Tek alt çizgi: feature prefix (camelCase) + `_` + alan (camelCase): `home_dailyGoalTitle`, `conversation_phaseListening`, `report_grammar`, `errors_network`, `common_retry`. İç içe JSON kullanılmaz; genel kelimeler `common_*` altındadır.

### 14.2 Yeni Anahtar Ekleme

1. `assets/locales/tr.json` ve `assets/locales/en.json` dosyalarının **ikisine** ekle.
2. `rps lang`, ardından `dart format lib/product/init/localization/locale_keys.g.dart`.
3. `LocaleKeys.<key>.tr()` ile kullan; parametre gerekiyorsa `tr(args: [...])` ve JSON'da `{}`.

Kullanılmayan anahtar bırakılmaz. Denetleyici `locale-mismatch` ile eksik / fazla / boş anahtarı yakalar.

---

## 15. İsimlendirme Kuralları

- Identifier'lar **İngilizce**; Türkçe yalnızca locale JSON değerlerinde ve skill / doküman metinlerinde.

| Tip | Suffix | Örnek |
|-----|--------|-------|
| Sayfa / ekran | `View` | `HomeView`, `ConversationView` |
| Cubit / State | `Cubit` / `State` | `ConversationCubit`, `ConversationState` |
| Service | `Service` | `SessionService`, `FirestoreSessionService` |
| Model | `Model` | `ChatTurnModel`, `SessionFeedbackModel` |
| Painter | `Painter` | `AiOrbPainter` |
| Widget | yok | `GlowMicButton`, `ChatBubble` |

- `Page` / `Screen` suffix'i kullanılmaz (istisna: GoRouter sayfası `AppPage`).
- Dosya adı `snake_case`, dosya başına 1 public class (extension / enum eşlik edebilir).
- `_Private` sınıf yalnızca aynı dosyada kullanılır; 2+ dosya kullanıyorsa public yap, kendi dosyasına çıkar.

### 15.0 Dart 3.13 sözdizimi

Proje Dart 3.13 constructor sözdizimini kullanır (`const new(...)`, `const new _()`, `factory fromJson(...)`, enum'larda `new(this.x)`). Elle klasik sözdizimiyle yazılan kod `dart fix --apply lib` ile dönüştürülür; skill örneklerindeki klasik sözdizimi yalnızca okunabilirlik içindir.

### 15.1 Yorumlar — yazılmaz

Kodda açıklama yorumu (`//`, `///`, `/* */`) **tutulmaz**. Kod kendini anlatır: açıklayıcı isimler, küçük metotlar, isimli sabitler (`AppConstants.maxUserTurnsPerSession`). Yalnızca işlevsel direktifler kalır: `// ignore: <lint>`, `// ignore_for_file: <lint>`, `// rules-ignore: <kural> — <gerekçe>`. Kararın gerekçesi commit mesajına / PR açıklamasına ya da ilgili skill'e yazılır. Denetleyici kuralı: `no-comments`.

---

## 16. Kontrol Listesi

**Widget** (`speakdaily-ui`)
1. Dosya başına 1 public widget; `*_widgets.dart` yok
2. Her dosya ≤ 300 satır; `build()` ≤ 80 satır (hedef 50)
3. Tüm sınıflar `final class` (freezed ve base / interface sınıflar hariç); widget'lar `const` constructor + `super.key`
4. Method-widget yok (`Widget _buildXxx()`)
5. Açıklama yorumu yok (§ 15.1)

**State & mimari** (`speakdaily-state-cubit`, `speakdaily-data`)
6. State `ViewStatus` + `errorMessage`; `isLoading` bool'u yok. Tur motoru için yalnızca `ConversationPhase` (§ 20.5)
7. Cubit kapsamı § 4.3'e uygun
8. Domain state ve servis çağrısı widget / mixin'de değil, Cubit'te; `view/` dosyasında mantık yok (§ 4.3.2)
9. `XService()` constructor yok — `DIManager.xService`
10. Firebase SDK yalnızca `product/services/` (+ `init/firebase/`) altında; servis metotları hata yutmuyor

**Hata yönetimi**
11. Her async cubit metodu `on Object catch (e, st)` ile sarılı ve `DIManager.errorReporter.recordError(...)` çağırıyor
12. Kullanıcı mesajı `ErrorMessageMapper.fromException` ile; ham exception gösterilmiyor
13. View loading / error / empty / data durumlarını ele alıyor
14. Kullanıcı aksiyonlarına geri bildirim var (`AppSnackBar`, durum etiketi, hata çubuğu)

**Token & metin** (`speakdaily-ui`)
15. Magic number yok: UI değerleri token, iş kuralları isimli sabit; feature / component / service içinde `static const` yok (§ 8.4)
16. `BorderRadius.circular`, `Color(...)`, `TextStyle(...)`, `BoxShadow(...)`, sayısal `SizedBox` / `EdgeInsets` yok
17. Hardcoded UI metni yok — `LocaleKeys` (TR + EN)

**Ortak UI katmanı** (§ 9A)
18. `showModalBottomSheet` yok — `AppSheet`; `CircularProgressIndicator` yok — `AppLoadingIndicator`; snackbar `AppSnackBar`
19. Buton `AppButton` / `AppIconButton`; `styleFrom` yok

**Routing & genel**
20. Typed route (`ConversationRoute(id).push<bool>(context)`); `Navigator.push` yok
21. `flutter analyze`, `flutter test` ve `tools/rules` temiz; model / state / route değiştiyse `rps gen`, çeviri değiştiyse `rps lang` + format
22. Manuel smoke test: ana sayfa, sesli tur, yazılı tur, hata + tekrar dene, bitir + rapor, demo modu

---

## 18. Test

- Saf mantık (hesaplayıcılar, parser'lar, model `fromJson`) için **birim testi zorunlu** (ör. `test/product/streak_calculator_test.dart`).
- Cubit akışları sahte servislerle test edilir: servisler `getIt`'e sahte uygulamayla kaydedilir (ör. `test/features/conversation_cubit_test.dart`). Gerçek Firebase / mikrofon testte kullanılmaz.
- Widget testleri isteğe bağlıdır; sonsuz animasyon içeren ekranlarda `pumpAndSettle` yerine süreli `pump` kullanılır.

---

## 19. Build & Komut Referansı

```bash
rps gen                                            # build_runner: freezed / json / route
rps lang && dart format lib/product/init/localization/locale_keys.g.dart
rps rules                                          # tam tarama (baseline ratchet)
dart run tools/rules/check_rules.dart --base origin/main   # PR öncesi: yalnızca eklenen satırlar
rps clean                                          # flutter clean && flutter pub get
dart fix --apply lib && dart format lib            # yeni sözdizimi + format
flutter analyze
flutter test
flutter run -d chrome --dart-define=RECAPTCHA_SITE_KEY=...
```
