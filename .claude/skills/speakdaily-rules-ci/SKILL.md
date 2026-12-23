---
name: speakdaily-rules-ci
description: SpeakDaily bilinçli kural istisnaları ve kural denetleyicisi: izinli istisnalar tablosu, // rules-ignore kullanımı, tools/rules kural id'leri ve bölümleri (magic-number, no-comments, skill-drift, voice-plugin-outside-services…), yerel kontrol akışı, kural kırıldığında karar adımları ve yeni kural ekleme tarifi. Bir denetleyici kuralı kırıldığında, istisna gerekip gerekmediğine karar verirken, rules-ignore eklerken ya da tools/rules'a kural eklerken kullan (kural ihlali, lint, checker; rule violation).
---

# SpeakDaily — İstisnalar ve Kural Denetleyicisi

Bu skill `speakdaily-flutter` çekirdeğinin parçasıdır; çekirdek kurallar her zaman geçerlidir.

**Kapsam:** § 17 (bilinçli istisnalar), § 17.1 (otomatik denetim, kural id tablosu).

---

## 17. Bilinçli İstisnalar

Kural ihlali gibi görünen ama izinli durumlar. Yeni istisna gerekiyorsa satıra `// rules-ignore: <kural> — <gerekçe>` yazılır ve bu tabloya eklenir.

| Kural | İstisna |
|-------|---------|
| § 15 `Page` suffix | `AppPage` — GoRouter `CustomTransitionPage` tipini extend eder |
| § 9A | `product/components/**`, `init/theme/**` ve `utils/constants/` kaynak dosyaları — yasaklı API'leri yalnızca bunlar çağırır |
| § 9A buton | `IconButton` ve `TextButton` (üst bar "Bitir", hata çubuğu "Tekrar dene") — temadan stillenir, `styleFrom` almaz |
| § 4.1 durum enum'u | `ConversationPhase` (tur motoru, § 20.5) ve `AuthStatus` (oturum, § 4.5) — domain durum makineleri |
| § 7.4 unawaited | Konuşma turlarının best-effort Firestore yazımı (`ConversationRecorder`); arka planda Remote Config indirme; `CrashlyticsErrorReporter` içindeki Crashlytics çağrıları; `StreamListenable.dispose` içindeki abonelik iptali; animasyon controller'ları |
| § 8 sayı | Enum tanımları, token / spec dosyaları (`utils/constants/`), `color_ext` |
| § 14 metin | Marka adı `SpeakDaily`; AI prompt metinleri (İngilizce, lokalize edilmez) |
| § 12.1 Firebase | `init/firebase/` (Firebase + App Check başlatma), `crashlytics_error_reporter.dart` |

---

### 17.1 Otomatik Denetim ve `rules-ignore`

Makineyle kontrol edilebilen kurallar `tools/rules/` altındadır (`rule_set.dart`: satır kuralları, `content_rules.dart`: magic number / yorum / freezed / servis). PR öncesi yerelde çalıştırılır:

```bash
dart run tools/rules/check_rules.dart --base origin/main      # yalnızca eklenen satırlar
dart run tools/rules/check_rules.dart --all --baseline tools/rules/baseline.json   # tüm lib/ (rps rules)
```

Tam tarama `tools/rules/baseline.json`'a göre yapılır (ratchet: sayı artamaz; bugün baseline boş).

| Kural id | Bölüm | Ne yakalar |
|---|---|---|
| `edge-insets-literal`, `border-radius-literal`, `sized-box-literal`, `color-literal` | § 8 | Sayısal `EdgeInsets` / `BorderRadius` / `SizedBox`, renk literal'i |
| `magic-number` | § 8 | Token / isimli sabit yerine çıplak sayı; UI dosyasında yerel `double` sabit |
| `local-constant`, `curve-literal` | § 8.4 | Feature / component / service içinde `static const`; `AppCurves` yerine `Curves.*` |
| `view-logic` | § 4.3.2 | `view/` dosyasında `async` metot, form controller'ı, `GlobalKey`, `setState`, `DIManager` |
| `log-tag-literal` | § 13.2 | `AppLogTags` yerine düz metin `reason` |
| `text-style`, `box-shadow`, `snack-bar`, `show-dialog`, `bottom-sheet`, `date-time-picker`, `progress-indicator`, `button-style-from`, `date-format`, `launcher` | § 9A | Ortak UI katmanı dışındaki Flutter API'leri |
| `build-method`, `non-final-class`, `multiple-public-widgets`, `file-too-long`, `part-directive` | § 4A, § 5 | Widget / dosya yapısı |
| `equatable-state`, `equatable-model`, `manual-copywith`, `copywith-clear-flag` | § 4.1, § 12.2 | freezed olmayan state / model, elle `copyWith`, `clearX` bayrağı |
| `catch-without-report` | § 13 | Cubit'te raporlanmayan catch |
| `service-swallow` | § 12.1a | Serviste değişken bağlamadan `on X { }` |
| `service-constructor`, `firebase-outside-services`, `navigator-push` | § 7, § 10, § 12 | Mimari |
| `voice-plugin-outside-services` | § 20.1 | `SpeechToText()` / `FlutterTts()` servis dışında |
| `generative-model-outside-ai` | § 20.2 | Gemini modeli `services/ai/` dışında |
| `no-comments` | § 15.1 | Açıklama yorumu |
| `locale-mismatch` | § 14 | TR / EN anahtar eşitliği |
| `skill-drift` | § 0.1 | Skill / README'de anılan `App*.üye`, `DIManager.*`, `LocaleKeys.*` atıfı ya da `lib/…`, `tools/…` yolu kodda yok (❌ örnek blokları hariç) |
| `hardcoded-text`, `unawaited` (uyarı) | § 14, § 7.4 | Bloklamaz; review'da karar verilir |

Tablodaki (§ 17) bir istisna için satıra ya da bir üstüne `// rules-ignore: <kural-id> — <gerekçe>` yazılır. Gerekçesiz ya da tabloya uymayan ignore review'da reddedilir.

---

## Tarifler

### T1. Kural kırıldı — ne yapmalı?
1. Mesajdaki kural id'si ve `§` bölümünü oku; ilgili skill'de gerekçeye bak.
2. **Varsayılan: kodu düzelt.** Token'a / spec'e taşı, ortak bileşeni kullan, catch'i raporla.
3. Durum § 17'deki bir istisnaya birebir uyuyorsa `// rules-ignore: <kural-id> — <gerekçe>`.
4. Uymuyorsa ignore yazma; istisna önerisi PR açıklamasında tartışılır, kabul edilirse tabloya eklenir.
5. `skill-drift`: skill / README metnini yeni adla güncelle.

### T2. Yeni kural eklemek
1. Regex'le ifade edilebiliyorsa `tools/rules/rule_set.dart`'a `LineRule` (`id`, `pattern`, `message`, `section`, `allowedPaths` / `onlyPaths`, `severity`); bağlam gerekiyorsa `tools/rules/content_rules.dart`.
2. Kasıtlı ihlal içeren geçici dosyayla `--all` çalıştır: kural yakalıyor mu, geçerli kodu yakalamıyor mu? Geçici dosyayı sil.
3. Mevcut ihlalleri temizle ya da gerekçeyle baseline'a yaz (`--write-baseline`).
4. § 17.1 tablosuna satır ekle; `speakdaily-pr-check` listesini güncelle.
