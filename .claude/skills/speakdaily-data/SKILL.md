---
name: speakdaily-data
description: SpeakDaily veri ve hata kuralları ve tarifleri: DIManager ile DI, demo / canlı moda göre servis kaydı, arayüz + uygulama servis deseni (Firestore / Local), Firebase'in yalnızca servis katmanında kullanımı, servislerin hata yutmaması, freezed + json modeller (FirebaseModelHelper), Firestore veri yolu ve güvenlik kuralları (users/{uid}/sessions/{id}/turns), ErrorReporter / ErrorMessageMapper / ConversationException ile hata yönetimi. Servis, model, Firestore yolu, DI kaydı, güvenlik kuralı ya da hata akışı yazarken veya değiştirirken kullan (servis, model, Firebase, Firestore, hata; service, model, collection, security rules, error handling).
---

# SpeakDaily — Veri, DI ve Hata Yönetimi

Bu skill `speakdaily-flutter` çekirdeğinin parçasıdır; çekirdek kurallar her zaman geçerlidir.

**Kapsam:** § 11 (DI), § 12 (servis, model, Firestore), § 13 (hata yönetimi).

---

## 11. Dependency Injection

### 11.1 Erişim `DIManager` Üzerinden

`lib/product/init/di/di_manager.dart` tek erişim noktasıdır:

```dart
DIManager.errorReporter
DIManager.runtime            // AppRuntime: demo mu, neden
DIManager.sessionService
DIManager.progressService
DIManager.speechService
DIManager.createConversationAi()   // her oturuma yeni sohbet bağlamı (factory)
```

### 11.2 Demo / Canlı Mod

Uygulama açılışta `AppBootstrapper.prepare()` ile bir `AppRuntime` üretir (§ 20.4). `registerServices` bu değere göre **aynı arayüzün** farklı uygulamasını kaydeder:

| Arayüz | Canlı | Demo |
|---|---|---|
| `AuthService` | `FirebaseAuthService` (e-posta, Google, anonim + hesap bağlama) | `LocalAuthService` (bellekte hesaplar) |
| `ConversationAiService` (factory) | `GeminiConversationAiService` | `DemoConversationAiService` |
| `SessionService` | `FirestoreSessionService` | `LocalSessionService` |
| `ProgressService` | `FirestoreProgressService` | `LocalProgressService` |
| `ErrorReporter` | `CrashlyticsErrorReporter` (web'de `ConsoleErrorReporter`) | `ConsoleErrorReporter` |

Feature kodu hangi uygulamanın çalıştığını bilmez; yalnızca arayüzü kullanır. Ekran farkı gerekiyorsa (`DemoBanner`) `DIManager.runtime` okunur.

### 11.3 Yeni Servis Kaydı

1. Arayüz: `product/services/<alan>/<ad>_service.dart` (`abstract interface class XService`).
2. Uygulama(lar): aynı klasörde (`firestore_x_service.dart`, `local_x_service.dart`).
3. `service_registration.dart`'ta moda göre `registerLazySingleton<XService>(...)`.
4. `DIManager`'a getter: `static XService get xService => getIt<XService>();`.

Yalnızca tek uygulaması olan servisler (`RemoteConfigService`) arayüzsüz `final class` olabilir.

### 11.4 Kimlik Doğrulama

- `AuthService` (`lib/product/services/auth/auth_service.dart`) kullanıcıyı `AppUserModel` olarak verir; Firebase `User` tipi servis dışına çıkmaz.
- Anonim kullanıcı kayıt olunca `linkWithCredential`, Google'da `linkWithCredential` / web'de `linkWithPopup` kullanılır; `uid` değişmez, Firestore yolu (`users/{uid}`) aynı kalır. Google hesabı zaten varsa (`credential-already-in-use`) o hesaba giriş yapılır.
- Google: mobilde `google_sign_in` (`GoogleSignIn.instance.initialize` + `authenticate`, Android istemci kimliği `google-services.json`'daki `default_web_client_id`'den), web'de Firebase popup. İptal `AuthException(AuthError.cancelled)` olarak fırlatılır.
- Kayıt sonrası görünen ad güncellenir ve doğrulama e-postası gönderilir.
- Auth hataları `ErrorMessageMapper` içinde Firebase kodlarından (`invalid-credential`, `email-already-in-use`, `weak-password`…) ve `AuthError`'dan çevrilir.

---

## 12. Network / Data

### 12.1 Firebase Yalnızca Service Katmanında

`cloud_firestore`, `firebase_auth`, `firebase_remote_config`, `firebase_ai` ile doğrudan konuşan tek yer `lib/product/services/`'tir. İstisnalar: Firebase / App Check başlatma `lib/product/init/firebase/`, Crashlytics `lib/product/utils/error/crashlytics_error_reporter.dart`. Widget / cubit içinde `FirebaseFirestore.instance` vb. **yasak**.

### 12.1a Servisler Hata Yutmaz

Servis metotları exception'ı yakalayıp `null` / `false` dönmez; hata fırlatılır, cubit yakalar, raporlar ve gösterir. `null` yalnızca "kayıt yok" anlamındadır.

```dart
// ❌ YANLIŞ
Future<bool> completeSession(...) async {
  try { await ref.update(...); return true; } on Exception { return false; }
}

// ✅ DOĞRU
Future<void> completeSession(...) => ref.update(...);
```

Bilinçli best-effort akışlar (ör. konuşma turunun arka planda yazılması) hatayı yine **raporlar**: `on Object catch (e, st) { DIManager.errorReporter.recordError(...); }`.

### 12.2 Model Pattern

Firestore'a yazılan / AI'dan gelen modeller **freezed + json_serializable**:

```dart
@freezed
abstract class ChatTurnModel with _$ChatTurnModel {
  const factory ChatTurnModel({
    required TurnRole role,
    required String text,
    @JsonKey(
      fromJson: FirebaseModelHelper.timestampToDateTime,
      toJson: FirebaseModelHelper.dateTimeToTimestamp,
    )
    DateTime? createdAt,
  }) = _ChatTurnModel;

  factory ChatTurnModel.fromJson(Map<String, dynamic> json) =>
      _$ChatTurnModelFromJson(json);
}
```

- `explicit_to_json: true` `build.yaml`'da globaldir.
- AI'dan gelen JSON'da alanlar eksik olabilir: listeler `@Default([])`, metinler `@Default('')`.
- İstemcide yaşayan değer nesneleri (`ScenarioModel`, `ModelSettingsModel`) freezed olur ama JSON zorunlu değildir.
- Koleksiyon ve alan adları string literal değil, `Collections` / `FirebaseField` enum'larıyla (`lib/product/utils/enums/firebase_enum.dart`).

### 12.3 Firestore Veri Yolu

```
users/{uid}                         # ProgressModel alanları: streakDays, lastPracticeDay, todaySeconds
users/{uid}/sessions/{sessionId}    # scenarioId, level, status, turnCount, durationSeconds, feedback, createdAt, completedAt
users/{uid}/sessions/{id}/turns/{turnId}   # role, text, createdAt (yalnızca eklenir)
```

Seri ve günlük süre hesabı saf `StreakCalculator`'dadır (`lib/product/utils/helpers/streak_calculator.dart`); Firestore ve Local uygulamaları aynı hesaplayıcıyı kullanır.

### 12.4 Statik Veri

Senaryolar `ScenarioCatalog`'dadır (`lib/product/init/data/scenario_catalog.dart`). Senaryo başlıkları `LocaleKeys`, AI'a giden tarif İngilizce metindir. 100 satırı aşan statik veri `assets/data/*.json`'a taşınır.

---

## 13. Hata Yönetimi

### 13.1 Üç Katman

| Katman | Dosya | Görev |
|--------|-------|-------|
| **Yakalama** | Cubit `try/catch` | Her async metot `on Object catch (e, st)` |
| **Raporlama** | `lib/product/utils/error/error_reporter.dart` | `DIManager.errorReporter.recordError(e, st, reason: AppLogTags.conversationSendTurn)` |
| **Gösterim** | `lib/product/utils/error/error_message_mapper.dart` | `ErrorMessageMapper.fromException(e)` → `LocaleKeys.errors_*` |

### 13.2 ErrorReporter

- Mobilde `CrashlyticsErrorReporter` (debug'da toplama kapalı, konsola yazar), web ve demo modunda `ConsoleErrorReporter`.
- `main.dart` global handler'ları (`FlutterError.onError`, `PlatformDispatcher.instance.onError`, `runZonedGuarded`) reporter'a bağlıdır.
- `reason` her zaman `AppLogTags`'ten gelir (kural: `log-tag-literal`); değer formatı `'<Feature>.<metot>'`. Metotlar `void` döner; `await` yazılmaz.

### 13.3 ErrorMessageMapper

Firebase, Gemini (`QuotaExceeded`, `ServerException`, `InvalidApiKey`…), ağ ve domain hatalarını (`ConversationException`) `LocaleKeys.errors_*` mesajlarına çevirir. **Ham exception mesajı kullanıcıya gösterilmez.** Yeni domain hatası için `ConversationError` enum'una değer ve mapper'a case eklenir.

### 13.4 Kullanıcı Geri Bildirimi

- Kritik aksiyonların (gönder, bitir) sonucu kullanıcıya gösterilir; sessiz `return` yasak.
- Snackbar yalnızca `AppSnackBar.success / error / info` ile.
- Tur hatası ekranı silmez: `ConversationErrorBar` mesaj + "tekrar dene" gösterir.

---

## Tarifler

### T1. Yeni model
Referans: `lib/product/models/chat_turn_model.dart`.
1. `@freezed abstract class XModel with _$XModel` + `fromJson`.
2. Tarih alanları `FirebaseModelHelper` dönüştürücüleriyle.
3. `rps gen`; `.freezed.dart` / `.g.dart` commit'lenir.

### T2. Yeni servis (iki modlu)
Referans: `lib/product/services/session/`.
1. Arayüz + Firestore uygulaması + Local uygulaması.
2. Firestore uygulaması kullanıcı kimliğini `DIManager.authService.requireUserId` ile alır.
3. Kayıt `service_registration.dart`, getter `DIManager`.
4. Local uygulama demo modunda gerçekçi davranır (bellekte tutar), testlerde sahte olarak da kullanılabilir.

### T3. Yeni Firestore yolu → güvenlik kuralı
1. `firestore.rules`'a `match` bloğu; sahiplik `signedInAs(userId)`.
2. Yalnızca eklenen kayıtlar (`turns`) `allow create` alır, `update` / `delete` almaz.
3. İstemcinin yazabileceği alanlar ve tipler doğrulanır (`role in ['user', 'assistant']`, metin uzunluğu).
4. Kurallar elle deploy edilir: `firebase deploy --only firestore:rules`.

### T4. Yeni hata tipi
Referans: `lib/product/utils/error/conversation_exception.dart`.
1. Enum'a değer ekle, servis / cubit fırlatsın.
2. `ErrorMessageMapper.fromException`'a case; mesaj `LocaleKeys.errors_*` (TR + EN).
