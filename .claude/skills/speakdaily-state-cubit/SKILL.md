---
name: speakdaily-state-cubit
description: SpeakDaily cubit, state ve view kuralları ve tarifleri: freezed state + ViewStatus, copyWith(null) anlamı, cubit kapsamı (ekran kapsamlı varsayılan), provider kabuğu + body kalıbı, ekranlar arası tazeleme (push<bool>), sheet'e veri taşıma, 4 durumlu view (loading / error / empty / data), yüksek frekanslı UI verisinin (mikrofon seviyesi) state dışında tutulması, mixin ve setState/unawaited sınırları. Cubit, state, ekran ya da async kullanıcı akışı yazarken veya değiştirirken kullan (cubit, bloc, state, ekran, akış; screen, state, async flow).
---

# SpeakDaily — State, Cubit ve View

Bu skill `speakdaily-flutter` çekirdeğinin parçasıdır; çekirdek kurallar (yapı, dosya boyutu, isimlendirme, yorum yasağı, kontrol listesi) her zaman geçerlidir.

**Kapsam:** § 4.1–4.4 (state, cubit, kapsam, view), § 6 (mixin), § 7 (state yönetimi).

---

## 4. State, Cubit ve View

### 4.1 State — `ViewStatus` + freezed

Yükleme ve aksiyon durumları ortak `ViewStatus` enum'unu (`lib/product/utils/enums/view_status.dart`) kullanır:

```dart
enum ViewStatus { initial, loading, success, failure }
```

- Feature'a özel yükleme enum'u (`HomeStatus`) ve `isLoading` bool'u **yazılmaz**; `status.isLoading` kullanılır.
- Ekran hem veri yüklüyor hem aksiyon yapıyorsa iki alan tutulur: `status` (yükleme) ve `actionStatus` / anlamlı adlı ikinci alan (ör. `ConversationState.reportStatus`).
- **İstisna — domain durum makineleri:** yükleme durumu olmayan iki durum makinesi kendi enum'unu kullanır. Tur motoru `ConversationPhase` (`idle → listening → thinking → speaking`, § 20.5); oturum `AuthStatus` (`unknown → signedOut ↔ guest → member`, § 4.5). Yeni bir durum makinesi gerekiyorsa önce skill'e eklenir.

```dart
@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(ViewStatus.initial) ViewStatus status,
    ProgressModel? progress,
    DemoReason? demoReason,
    String? errorMessage,
  }) = _HomeState;
}
```

- State'ler `@freezed abstract class`; `copyWith`, `==`, `toString` üretilir. Elle `copyWith` / `Equatable` yazılmaz.
- freezed `copyWith`'te **`null` geçmek alanı temizler**; alanı korumak için parametre verilmez. Yeni istek başlarken hata `copyWith(errorMessage: null)` ile temizlenir (`clearError` bayrağı yazılmaz).
- Hata alanının adı her state'te `errorMessage`.
- Getter gerekiyorsa `const XState._();` eklenir (ör. `ConversationState.userTurnCount`).
- freezed listeleri değiştirilemez: `copyWith(turns: [...state.turns, turn])`.

### 4.2 Cubit — try/catch + ErrorReporter zorunlu (§ 13)

```dart
final class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState(demoReason: DIManager.runtime.demoReason));

  Future<void> load() async {
    emit(state.copyWith(status: ViewStatus.loading, errorMessage: null));
    try {
      final progress = await DIManager.progressService.getProgress();
      if (isClosed) return;
      emit(state.copyWith(status: ViewStatus.success, progress: progress));
    } on Object catch (e, st) {
      DIManager.errorReporter.recordError(e, st, reason: AppLogTags.homeLoad);
      if (isClosed) return;
      emit(state.copyWith(
        status: ViewStatus.failure,
        errorMessage: ErrorMessageMapper.fromException(e),
      ));
    }
  }
}
```

- Servisler `DIManager` üzerinden çağrılır (§ 11).
- **Her async metot** `on Object catch (e, st)` ile sarılı; sıra: **1)** `recordError` **2)** `ErrorMessageMapper` ile kullanıcı mesajı.
- Her `await`'ten sonra `emit` öncesi `if (isClosed) return;`.
- Cubit kaynak tutuyorsa (`SpeechService` dinlemesi, seslendirme) `close()` override edilir ve kaynak bırakılır (`ConversationCubit.close`).

### 4.3 Cubit Kapsamı

| Tür | Ne zaman | Nasıl |
|-----|----------|-------|
| **Global** (DI singleton) | Uygulama boyunca yaşayan ve birçok ekranın okuduğu state | Bugün yalnızca `AuthCubit` (oturum: router yönlendirmesi, ana sayfa selamlaması, hesap ekranı okur). `DIManager.authCubit` ile erişilir, `App`'te `BlocProvider.value` ile tüm ağaca verilir. Yeni global cubit gerekçesiyle eklenir |
| **Ekran kapsamlı** (varsayılan) | Ana sayfa, konuşma oturumu, rapor | DI'a kaydedilmez; view'da `BlocProvider(create: (_) => XCubit(...)..load().ignore())` |

Konuşma oturumu ekran kapsamlıdır: ekrandan çıkınca cubit kapanır, dinleme ve seslendirme durur.

#### 4.3.1 Kalıplar

**Provider kabuğu + body.** Public view yalnızca provider kabuğudur; içerik aynı dosyadaki private `_XBody` widget'ındadır:

```dart
final class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => HomeCubit()..load().ignore(),
    child: const _HomeBody(),
  );
}
```

**Ekranlar arası tazeleme.** Konuşma ekranı oturum kaydedildiyse `context.pop(true)` ile kapanır; ana sayfa sonucu bekler ve kendi cubit'ini tazeler:

```dart
final changed = await ConversationRoute(scenario.id).push<bool>(context);
if ((changed ?? false) && context.mounted) {
  await context.read<HomeCubit>().load(refresh: true);
}
```

**Sheet'e veri taşıma.** Rapor sheet'i yalnızca gösterim yapar; cubit taşımaz, veriyi parametre olarak alır: `SessionReportView.show(context, feedback)`. Sheet bir cubit okuyacaksa açan taraf `context.read<XCubit>()` alır ve `BlocProvider.value` ile verir.

**Yenileme.** `load(refresh: true)` mevcut veriyi ekranda tutar; `status` `loading`'e çekilmez.

**Yüksek frekanslı UI verisi state'e girmez.** Mikrofon seviyesi saniyede onlarca kez değişir; state'e yazmak tüm ekranı yeniden çizer. Cubit bunu `ValueListenable<double> get soundLevel` olarak dışarı verir; yalnızca animasyon widget'ları (`AiOrb`, `VoiceWaveform`, `GlowMicButton`) dinler.

#### 4.3.2 Ekran dosyasında mantık olmaz

`view/` dosyası yalnızca ekranı kurar: provider kabuğu, `BlocListener` / `BlocBuilder`, yerleşim. Şunlar orada **yazılmaz** (kural: `view-logic`):

| Ne | Nereye |
|---|---|
| İş mantığı, servis çağrısı | Cubit |
| Form controller'ları, `GlobalKey`, gönderme | `mixin/` (ör. `lib/features/auth/mixin/login_form_mixin.dart`), form `widget/` altında |
| Sayfa / sheet açıp sonucuna göre davranma | `mixin/` (ör. `lib/features/conversation/mixin/conversation_flow_mixin.dart`) |
| State'ten türetilen değer | State ya da model getter'ı (`HomeState.quickStartScenario`) |
| Duruma göre renk / ikon / etiket | Görsel enum (`ConversationVisual`) |

### 4.4 View — 4 durum zorunlu

```dart
BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) => switch (state.status) {
    ViewStatus.initial || ViewStatus.loading => const AppLoadingIndicator(),
    ViewStatus.failure => ErrorRetry(
        message: state.errorMessage ?? LocaleKeys.errors_unknown.tr(),
        onRetry: context.read<HomeCubit>().load,
      ),
    ViewStatus.success => HomeContent(state: state),
  },
)
```

Her async UI **loading / error / empty / data** durumlarını kapsar. Konuşma ekranında: oturum açılırken küre "hazırlanıyor" durumunda, açılış başarısızsa `ErrorRetry`, tur hatalarında ekran korunur ve `ConversationErrorBar` "tekrar dene" sunar.

Tek seferlik yan etkiler (rapor sheet'ini açmak, snackbar) `BlocListener` ile yapılır; `listenWhen` ile yalnızca ilgili alan değişince tetiklenir.

### 4.5 Oturum ve Auth Akışı

- **`AuthCubit` (global):** `AuthService.authStateChanges()`'i dinler, `AuthState(status, user)` yayar ve `ErrorReporter.setUserId`'yi günceller. Açılışta `AppBootstrapper.start()` ilk oturum olayını (`ready`) bekler; böylece ilk ekran doğru açılır.
- **`AuthFormCubit` (ekran kapsamlı):** karşılama, giriş, kayıt ve şifre sıfırlama ekranlarının her biri kendi örneğini oluşturur. Tek metot `_run(method, action)` kalıbı: `actionStatus` + `activeMethod` (hangi butonun yüklendiği) + `errorMessage`. İptal edilen Google girişi (`AuthException(AuthError.cancelled)`) hata göstermez.
- **Navigasyon state'ten gelir:** başarılı girişten sonra ekran kendisi yönlendirme yapmaz; oturum değişince router `AuthRedirect` (`lib/product/init/router/auth_redirect.dart`) ile doğru sayfaya geçer. Ekran yalnızca geri bildirim (snackbar) gösterir.
- **Misafir → hesap:** misafir (anonim) kullanıcı kayıt olunca veya Google ile girince hesap **bağlanır** (aynı `uid`), Firestore verisi korunur. Var olan bir hesaba giriş yaparsa misafir verisi taşınmaz; giriş ekranı bunu `AuthNotice` ile söyler.
- Form controller'ları `AuthFormMixin` ve onu genişleten form mixin'lerindedir (`LoginFormMixin`…), doğrulama `AuthValidators` ile; cubit yalnızca son değerleri alır.

---

## 6. Mixin Politikası

- Mixin yalnızca UI tarafı içindir: form / scroll controller'ları ve `dispose`, sayfa veya sheet açıp sonucunu cubit'e iletmek.
- Mixin'de domain state ya da `DIManager.xService` çağrısı **yasak**; o mantık cubit'e aittir.
- Mantık ekrandan çıkıyorsa mixin tek kullanıcılı da olabilir; yalnızca birkaç satırlık lokal UI state'i (basılı efekti, animasyon) widget'ta kalır.

---

## 7. State Management Kuralları

### 7.1 Akış: View → Cubit → Service

```dart
// ❌ YANLIŞ — widget'tan servis çağrısı
onPressed: () => DIManager.speechService.speak(text)

// ✅ DOĞRU
onPressed: context.read<ConversationCubit>().onMicPressed
```

### 7.2 Service Constructor'ı YASAK

`DeviceSpeechService()` gibi doğrudan kurulum yalnızca `lib/product/init/di/` içinde yapılır; her yerde `DIManager.speechService`.

### 7.3 setState — Yalnızca Lokal UI State

| Kullanım | İzin |
|----------|------|
| Klavye / ses modu geçişi, basılı efekti, scroll controller, text controller | ✅ |
| Animasyon controller'ları ve değerleri | ✅ |
| Konuşma turları, ilerleme, rapor, network loading flag'i | ❌ — Cubit |

### 7.4 `unawaited(...)` — Ne Zaman Serbest?

| Durum | İzin |
|-------|------|
| Hatasını kendisi state'e yazan cubit metodunu tetiklemek (`..load().ignore()`) | ✅ |
| Log / ErrorReporter | ✅ |
| Animasyon controller'ları | ✅ |
| Konuşma turunun Firestore'a best-effort yazımı (hata raporlanır, akış durmaz — § 20.5) | ✅ |
| Kullanıcının başlattığı aksiyon (gönder, bitir) | ❌ — `await` edilir, sonucu state'e yazılır |

---

## Tarifler

### T1. Yeni ekran (yükle + göster)

Referans: `lib/features/home/cubit/home_cubit.dart`, `lib/features/home/view/home_view.dart`.

1. **State**: `@freezed`; `status`, veri alanı, `errorMessage`.
2. **Cubit**: `load({bool refresh = false})` § 4.2 kalıbında.
3. **View**: provider kabuğu + `_XBody`; `switch (state.status)` ile 4 durum.
4. **Route** ve **çeviri**: `speakdaily-ui` T5, `speakdaily-flutter` § 14.
5. **Test**: sahte servisle `load` başarı / hata akışı.

### T2. Çok adımlı async akış (tur motoru gibi)

Referans: `lib/features/conversation/cubit/conversation_cubit.dart`.

1. Durumları önce yaz: hangi alan yükleme (`ViewStatus`), hangisi domain durum makinesi (`ConversationPhase`).
2. Her geçiş tek bir metotta ve tek `emit` ile; geçiş koruması (`if (state.phase != ...) return;`) metodun başında.
3. Çift gönderimi engelle (tek bir "gönderiliyor" koşulu); başarısız turu silme, `pendingRetryText` ile tekrar denenebilir bırak.
4. Platform callback'lerini (konuşma tanıma sonucu, durum) cubit metotlarına bağla; callback içinde `isClosed` kontrolü yap.
5. `close()` içinde dinlemeyi ve seslendirmeyi durdur.
6. Testte sahte `SpeechService` ve `ConversationAiService` ile tüm geçişleri doğrula.
