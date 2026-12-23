---
name: speakdaily-ui
description: SpeakDaily UI kuralları ve tarifleri: koyu neon tasarım dili, canlı ama anlamlı animasyon ilkeleri, widget yapısı (final class, dosya başına bir public widget, method-widget yok), CustomPainter ayrımı, design token'ları ve magic number yasağı (AppSizes, AppPaddings, AppRadius, AppColors, AppGradients, AppShadows, AppDurations, animasyon spec'leri), tema ve metin stilleri, ortak UI katmanı (AppButton, AppIconButton, AppSheet, AppSnackBar, GlassCard, AuroraBackground, FadeSlideIn, GoalRing…) ve typed routing (GoRouter). Widget, ekran, animasyon, stil, boşluk/renk, sheet, buton, snackbar ya da route yazarken veya değiştirirken kullan (widget, UI, tasarım, animasyon, padding, renk, sheet, route; styling, animation, navigation).
---

# SpeakDaily — UI, Token ve Routing

Bu skill `speakdaily-flutter` çekirdeğinin parçasıdır; çekirdek kurallar her zaman geçerlidir.

**Kapsam:** § 2 (tasarım dili), § 5 (widget), § 8 (token'lar), § 9 (tema), § 9A (ortak UI katmanı), § 10 (routing).

---

## 2. UI/UX Tasarım Konsepti

### 2.1 Görsel Kimlik
- **Yalnızca koyu tema.** Lacivert zemin (`AppColors.background`), mor–mavi neon vurgular (`AppGradients.primary`), cam görünümlü kartlar (`GlassCard`).
- **Global arka plan:** her ekran `AuroraBackground` ile sarılır; `Scaffold` zemini temadan gelir, view'lar `backgroundColor` override etmez.
- **Parlama:** vurgulu öğeler `AppShadows.glow(color)` ile parlar; gölge rengi öğenin vurgu rengidir.

### 2.2 Renk Paleti (`lib/product/utils/constants/app_colors.dart`)

| Rol | Sembol |
|-----|--------|
| Zemin / derin zemin | `AppColors.background`, `AppColors.backgroundDeep` |
| Yüzey / yüksek yüzey | `AppColors.surface`, `AppColors.surfaceHigh` |
| İnce kenar | `AppColors.stroke` |
| Vurgular | `AppColors.violet`, `AppColors.blue`, `AppColors.cyan`, `AppColors.pink`, `AppColors.amber` |
| Durum | `AppColors.green` (başarı), `AppColors.red` (hata) |
| Metin | `AppColors.textPrimary`, `AppColors.textSecondary`, `AppColors.textMuted` |

### 2.4 Marka İşareti ve Splash
- İşaret tek çizimdir; geometrisi `AppBrandSpecs`'te (100'lük ızgara). Aynı yol `web/index.html`, `android/app/src/main/res/drawable/brand_mark.xml`, `ic_launcher_foreground.xml`, iOS `LaunchImage` ve uygulama ikonlarında da vardır; değişirse **hepsi birlikte** güncellenir.
- Açılış sırası: yerel splash (web'de `#splash`) → `SplashView` (Firebase ve oturum hazırlanırken) → uygulama. İşaret hepsinde ortada ve `AppSizes.splashMark` boyutundadır, geçişte zıplamaz.
- Splash'a yapay bekleme eklenmez.

### 2.3 Animasyon İlkeleri
- **Animasyon gerçek duruma bağlıdır, süs değildir.** Ses dalgası gerçek mikrofon seviyesine, AI küresi gerçek tur durumuna (`ConversationPhase`), hedef halkası gerçek ilerlemeye bağlanır.
- Her durumun rengi, etiketi ve enerjisi tek yerden gelir: `ConversationVisual` (`lib/features/conversation/widget/conversation_visual.dart`). `ConversationVisual.of(state)` state'i görsel duruma çevirir; küre, dalga, mikrofon, arka plan ve etiket bu tabloyu kullanır.
- Geçişler sert değil akışkan: renk ve enerji her karede hedefe yaklaşır (`Color.lerp`, yumuşatma katsayıları spec dosyalarında).
- Sürekli dönen animasyonlar `RepaintBoundary` içinde ve tek bir `AnimationController` ile çalışır; `CustomPainter` ayrı dosyadadır.
- Giriş animasyonları `FadeSlideIn` ile, sıralı gecikme `AppDurations.staggerStep` katlarıyla verilir.

---

## 5. Widget Kuralları

### 5.1 Bir Dosya = Bir Public Widget
- `*_widgets.dart` koleksiyon dosyası yazılmaz. Aynı dosyada yalnızca o widget'a hizmet eden `_Private` widget'lar olabilir.
- `CustomPainter` widget'tan ayrı dosyadadır (`ai_orb.dart` → `ai_orb_painter.dart`).

### 5.2 Boyut
- Dosya ≤ 300 satır (§ 4A); `build()` hedef ≤ 50, üst sınır 80 satır.

### 5.3 final class + const + super.key

```dart
// ✅ DOĞRU
final class ChatBubble extends StatelessWidget {
  const ChatBubble({required this.text, required this.isUser, super.key});
  final String text;
  final bool isUser;
}
```

`State` sınıfları dahil tüm sınıflar `final class` olur (`final class _AiOrbState extends State<AiOrb>`). İstisna: freezed sınıfları ve arayüz / base sınıflar.

### 5.4 Widget = Class, ASLA Method

```dart
// ❌ YANLIŞ
Widget _buildHeader() => Row(...);

// ✅ DOĞRU
final class _HomeHeader extends StatelessWidget { ... }
```

### 5.5 StatefulWidget Yalnızca Lokal UI State İçin
Animasyon / scroll / text controller, basılı efekti, klavye-ses modu geçişi. Domain verisi ve loading flag'i → Cubit.

### 5.6 Ortak Komponent Envanteri (`lib/product/components/`)

| Komponent | Amaç |
|-----------|------|
| `AuroraBackground` | Süzülen neon ışık lekeli global arka plan; `accent` ile vurgu rengi değişir |
| `GlassCard` | Bulanık, yarı saydam kart |
| `FadeSlideIn` | Gecikmeli süzülerek giriş |
| `GoalRing` | Dolan, parlayan dairesel ilerleme |
| `BrandMark` | Marka işareti: ses dalgalı konuşma balonu (splash, karşılama, auth ekranları); `animated` ile dalga hareket eder, sistemde animasyonlar kapalıysa durur |
| `ChatBubble` / `AssistantAvatar` | Konuşma balonu (`draft`) ve AI avatarı (konuşma ekranı, karşılama örneği) |
| `AppButton` | Gradyanlı ana buton (`isLoading`, `icon`, renkli logo için `leading`); `variant: AppButtonVariant.secondary` cam görünümlü, parlamasız ikincil buton |
| `AccountAvatar` | Kullanıcı baş harfi ya da misafir ikonu (ana sayfa, hesap ekranı) |
| `AppIconButton` | Yuvarlak cam ikon butonu (`highlighted`) |
| `AppChip` | Küçük etiket (seviye, süre) |
| `ScenarioIcon` | Senaryo ikonu (Hero etiketiyle) |
| `ErrorRetry` | Hata mesajı + tekrar dene |
| `AppLoadingIndicator` | Yükleniyor göstergesi |

Bir widget 2+ feature'da kullanılıyorsa buraya taşınır ve tablo güncellenir.

---

## 8. Design Tokens

**Genel kural: magic number yok.** `0`, `1`, `2` dışındaki her sayı:
- **UI değeriyse** token'dan gelir; widget / painter / component dosyalarında yerel `static const double` de yazılmaz.
- **İş kuralıysa** (tur sınırı, metin uzunluğu, günlük hedef) `AppConstants`'ta isimli sabittir.

| Token sınıfı | Ne için |
|---|---|
| `AppSizes` | Boşluk ölçeği (`xxxs`…`xxxl`), kutu ölçeği (`boxXXS`…`boxHuge`), bileşen ölçüleri (`micButton`, `scenarioIcon`, `goalRingStroke`…) |
| `AppPaddings` / `AppRadius` | Boşluk / köşe (`AppRadius.bubbleUser`, `AppRadius.pill`…) |
| `AppIconSizes` | İkon boyutu |
| `AppColors` + `color_ext` (`o10`…`o90`) | Renk ve opaklık |
| `AppGradients` | Gradyanlar (`primary`, `listening`, `warm`, `sunset`, `background`) |
| `AppShadows` | Parlama (`glow`) |
| `AppDurations` | Süreler (sayfa geçişi, döngüler, gecikmeler) |
| `AppBlurs` | Cam efekti bulanıklığı |
| `AppRatios` | Oran / çarpan (basılı ölçek, opaklık, balon genişliği, parlama gücü…) |
| `AppTypography` | Satır yüksekliği, harf aralığı (yalnızca tema ve metin `copyWith`) |
| `AppIcons` | Tüm ikonlar (`Icons.*` doğrudan kullanılmaz) |
| `AppMaxLines` | Satır sınırı (`maxLines: AppMaxLines.single`) — dar alanlarda metin taşmasın diye |
| `AppOrbSpecs`, `AppWaveSpecs`, `AppAuroraSpecs`, `AppRippleSpecs`, `AppBrandSpecs` | Çizim ve animasyon katsayıları (yumuşatma, genlik, faz) |
| `AppCurves` | Animasyon eğrileri |
| `AppKeys`, `AppSymbols`, `AppAssets` | Widget anahtarları / Hero etiketleri, metin sembolleri, dosya yolları |
| `AppConstants` | Paylaşılan iş kuralları |
| `AppAiConstants`, `AppSpeechConstants` | Model ve ses varsayılanları (`speakdaily-ai-voice`) |
| `AppAuthCodes`, `AppLogTags`, `AppPatterns` | Sağlayıcı kodları, hata etiketleri, regex'ler |

### 8.1 AppSizes
Boşluk ölçeği (4'lük ızgara): `zero 0 · xxxs 2 · xxs 4 · xs 8 · s 12 · m 16 · l 20 · xl 24 · xxl 28 · xxxl 32`.
Kutu ölçeği (8'lik ızgara): `boxXXS 40 · boxXS 48 · boxS 64 · boxM 96 · boxL 128 · boxXL 160 · boxXXL 200 · boxXXXL 240 · boxHuge 320`.
Ölçek dışı ara değer eklenmez; bileşene özgü ölçü anlamlı adla eklenir.

### 8.2 AppPaddings — Temel Sabitler + `+`

```dart
// ✅ DOĞRU
padding: AppPaddings.horizontalL + AppPaddings.topM
// ❌ YANLIŞ
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16)
```

Yeni kombinasyon sabiti eklenmez; `+` kullanılır.

### 8.3 Diğer
- `BorderRadius.circular` yerine `AppRadius.*`; özel şekiller (`bubbleUser`, `bubbleAssistant`, `sheetTop`) `AppRadius`'ta.
- `SizedBox(height: AppSizes.m)` ya da tercihen `Column(spacing: AppSizes.m)`.
- Renk literal (`Color(0x…)`) yasak; opaklık `AppColors.violet.o30` gibi `color_ext` ile. Painter'da hesaplanan opaklık spec sabitleriyle hesaplanır (`withValues(alpha: AppOrbSpecs.haloBaseAlpha + energy * ...)`).

### 8.4 Sabit Nerede Durur?
- `features/`, `components/` ve `services/` içinde `static const` yazılmaz (kural: `local-constant`); sabit `utils/constants/` altındaki **konu dosyasına** gider. `AppConstants` çöp kutusu değildir: yalnızca ürün kuralları.
- İstisna: route `path`'leri kendi route sınıfında, prompt metinleri `conversation_prompts.dart`'ta.
- Senaryo kimlikleri `ScenarioIds`, demo verisi `DemoContent` (`lib/product/init/data/`).
- Sıralı giriş gecikmesi adım sabitiyle değil bölüm enum'uyla verilir (`HomeSection.goal.delay`).

---

## 9. Theming

- Tek koyu tema: `lib/product/init/theme/app_theme.dart` (Material 3). Metin stilleri `lib/product/init/theme/app_text_theme.dart`.
- Bileşen temaları (input, snackbar, sheet, sayfa geçişi) temada; ekranlar override etmez.

---

## 9A. Ortak UI Katmanı — Tek Kaynak

| Konu | Kaynak | Feature kodu kullanır | Feature kodunda yasak |
|------|--------|-----------------------|-----------------------|
| Tipografi | `init/theme/app_text_theme.dart` | `context.textTheme.<slot>` (+ `copyWith(color:, fontWeight:, fontStyle:)`) | `TextStyle(...)`, `fontSize:` |
| Gölge / parlama | `utils/constants/app_shadows.dart` | `AppShadows.glow(color, strength:)` | `BoxShadow(...)` |
| Snackbar | `components/feedback/app_snack_bar.dart` | `AppSnackBar.info / success / error(msg)` | `ScaffoldMessenger`, `SnackBar(...)` |
| Bottom sheet | `components/sheet/app_sheet.dart` | `AppSheet.show(context, builder:)` | `showModalBottomSheet` |
| Buton | `components/button/` | `AppButton`, `AppIconButton`; satır içi metin aksiyonu için temalı `TextButton` | `ElevatedButton` + `styleFrom` |
| Spinner | `components/feedback/app_loading_indicator.dart` | `AppLoadingIndicator()`, `.inline()` | `CircularProgressIndicator(...)` |
| Arka plan | `components/background/aurora_background.dart` | `AuroraBackground(accent:, child:)` | Ekran başına gradient `DecoratedBox` |

- Metin stili 15 `TextTheme` slot'undan biridir; `copyWith` yalnızca `color`, `fontWeight`, `fontStyle` değiştirir.
- `InputDecoration` yalnızca içerik alanları alır (`hintText`, `counterText`…); kenarlık / dolgu temadan.
- Snackbar tipi: başarı → `success`, hata → `error`, nötr → `info`.
- Sheet içeriği kendi dosyasındadır; açma statik `show` metoduyla ve her zaman `AppSheet.show` üzerinden.

---

## 10. Navigation / Routing

- Route tanımları: `lib/product/init/router/app_routes.dart`; generated `app_routes.g.dart`.
- Her route `GoRouteData` + `@TypedGoRoute`; `buildPage` → `AppPage(child: ...)`.

```dart
// ✅ DOĞRU
await ConversationRoute(scenario.id).push<bool>(context);
context.pop(true);

// ❌ YANLIŞ
Navigator.push(context, MaterialPageRoute(builder: (_) => ConversationView(...)));
context.push('/conversation/cafe');
```

Sheet'i kapatan `context.pop()` serbesttir.

**Oturuma göre yönlendirme:** `AppRouter` her oturum değişiminde (`refreshListenable`) `AuthRedirect.resolve`'u çağırır. Oturum yoksa korunan sayfalar karşılamaya (`WelcomeRoute`), misafir karşılamadan ana sayfaya, hesap sahibi auth sayfalarından ana sayfaya gider; misafir giriş / kayıt sayfalarını açabilir (hesaba geçiş). Yeni bir auth sayfası eklenince `AuthRedirect` ve testi (`test/product/auth_redirect_test.dart`) birlikte güncellenir.

---

## Tarifler

### T1. Yeni widget
1. Dosya: `features/<feature>/widget/<ad>.dart`; tek public `final class`, `const` kurucu + `super.key`.
2. Görünüm: metin `context.textTheme`, boşluk `AppPaddings` / `AppSizes`, köşe `AppRadius`, renk `AppColors` + `.oNN`, parlama `AppShadows.glow`.
3. Domain verisi tutmaz; aksiyonu cubit'e iletir.

### T2. Yeni animasyonlu bileşen
Referans: `lib/features/conversation/widget/ai_orb.dart` + `lib/features/conversation/widget/ai_orb_painter.dart`.
1. Widget: `SingleTickerProviderStateMixin`, tek `AnimationController(..)..repeat()`, `dispose`'ta bırakılır.
2. Girdi: gerçek durum (`ConversationPhase`) + gerekiyorsa `ValueListenable<double>`; `AnimatedBuilder(animation: Listenable.merge([...]))`.
3. Painter ayrı dosyada; tüm katsayılar `AppXSpecs` sınıfında isimli sabit; `shouldRepaint` gerçekten değişen alanlara bakar.
4. `RepaintBoundary` ile sarılır.

### T3. Değer token'da yoksa
1. Ölçekteki en yakın adımı kullan.
2. Bileşene özgüyse anlamlı adla ekle: ölçü → `AppSizes`, süre → `AppDurations`, renk → `AppColors`, animasyon katsayısı → ilgili `AppXSpecs`.

### T4. Sheet açmak
Referans: `lib/features/session_report/view/session_report_view.dart`.
İçerik widget'ı kendi dosyasında, statik `show(context, ...)` içinden `AppSheet.show` çağrılır; sonuç dönüş değeriyle verilir.

### T5. Yeni route
1. `app_routes.dart`'a `@TypedGoRoute<XRoute>(path: XRoute.path)` + `final class XRoute extends GoRouteData with $XRoute`; parametreler kurucu alanları (`/conversation/:scenarioId`).
2. `rps gen`; kullanım `XRoute(...).push(context)` / `.go(context)`.
