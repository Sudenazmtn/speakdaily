---
name: speakdaily-pr-check
description: SpeakDaily PR / branch review — kural denetleyicisini, analyzer'ı, testleri ve format kontrolünü çalıştırır, ardından SpeakDaily skill'lerinin (speakdaily-flutter çekirdeği + speakdaily-state-cubit / speakdaily-ui / speakdaily-data / speakdaily-ai-voice) yargı gerektiren kurallarını gözden geçirir (cubit kapsamı, 4 durum, hata yönetimi, tur motoru, ses kaynaklarının bırakılması, prompt / şema senkronu, App Check / demo modu, lokalizasyon, Firestore kuralları) ve önem derecesine göre gruplanmış Türkçe rapor üretir. Bir branch'i, PR'ı ya da mevcut değişiklikleri kontrol etmesi / review etmesi / "PR check" yapması istendiğinde kullan.
---

# SpeakDaily PR Check

Bir PR'ı ya da mevcut değişiklikleri SpeakDaily kurallarına göre denetler. Kuralların kaynağı SpeakDaily skill'leridir: çekirdek [`speakdaily-flutter`](../speakdaily-flutter/SKILL.md) ve konuya göre [`speakdaily-state-cubit`](../speakdaily-state-cubit/SKILL.md), [`speakdaily-ui`](../speakdaily-ui/SKILL.md), [`speakdaily-data`](../speakdaily-data/SKILL.md), [`speakdaily-ai-voice`](../speakdaily-ai-voice/SKILL.md), [`speakdaily-rules-ci`](../speakdaily-rules-ci/SKILL.md). Review'a başlamadan önce çekirdeği ve değişikliğin dokunduğu alanların skill'lerini yükle.

**Varsayılan davranış: yalnızca raporla.** Kod değiştirme, commit atma ya da GitHub'a yorum yazma kullanıcı açıkça isterse yapılır.

---

## 1. Kapsamı belirle

| Girdi | Kapsam |
|---|---|
| Argüman yok | Mevcut branch + commit'lenmemiş değişiklikler, base `origin/main` |
| PR numarası | `gh pr view <N> --json baseRefName,headRefName,title,body,files` |
| Branch adı | O branch, base `origin/main` |

- Önce `git fetch origin`.
- PR mevcut branch değilse çalışma ağacını değiştirme; scratchpad'de worktree aç (`git worktree add`), iş bitince kaldır.
- Değişen dosyalar: `git diff --name-status $(git merge-base origin/main HEAD)`.

## 2. Makine kontrolleri

Hepsini çalıştır; biri başarısız olsa da diğerlerine devam et.

```bash
dart run tools/rules/check_rules.dart --base origin/main
flutter analyze
flutter test
git ls-files 'lib/*.dart' 'tools/*.dart' 'test/*.dart' | grep -vE '\.(g|freezed)\.dart$|firebase_options' \
  | xargs dart format --output=none --set-exit-if-changed
```

Değişiklik model, route ya da `assets/locales` içeriyorsa `rps gen` / `rps lang` sonrası `git status` ile generated kodun senkron olduğunu kontrol et; fark varsa raporla ve geri al.

## 3. Yargı gerektiren review

Değişen her dosyayı **tamamen** oku.

**Mimari & state**
- [ ] Cubit ekran kapsamlı ve `BlocProvider(create: ..load().ignore())` ile kuruluyor; yeni global cubit gerekçeli mi?
- [ ] State freezed + `ViewStatus` + `errorMessage`; yeni durum enum'u yalnızca gerçek bir domain durum makinesiyse (§ 4.1, § 20.5).
- [ ] `copyWith`'e geçilen `null` bilinçli (alanı temizler).
- [ ] Her `await` sonrası `if (isClosed) return;`; platform callback'lerinde de.
- [ ] Yüksek frekanslı veri (mikrofon seviyesi) state'e yazılmıyor.
- [ ] `view/` dosyası yalnızca ekranı kuruyor; mantık cubit'te, form ve sayfa akışı `mixin/`'de (§ 4.3.2).
- [ ] Yeni sabit doğru konu dosyasında; `AppConstants`'a yalnızca ürün kuralı eklenmiş (§ 8.4).
- [ ] View 4 durumu ele alıyor; tek seferlik yan etkiler `BlocListener` ile.

**AI & ses**
- [ ] Dinleme ve seslendirme aynı anda çalışamıyor; cubit `close()`'ta ikisini de bırakıyor (§ 20.1).
- [ ] Çift gönderim koruması ve başarısız turun korunması bozulmamış (§ 20.5).
- [ ] Prompt yalnızca `conversation_prompts.dart`'ta; rapor şeması ↔ `SessionFeedbackModel` ↔ demo raporu senkron (§ 20.2).
- [ ] Model adı / düşünme seviyesi Remote Config'ten; koda yeni model adı gömülmemiş (§ 20.3).
- [ ] App Check sağlayıcıları ve demo modu nedenleri doğru (§ 20.4).
- [ ] Tur sınırı / metin uzunluğu gibi maliyet sabitleri gerekçesiz değişmemiş (§ 20.6).

**Hata yönetimi**
- [ ] Cubit'te her async metot `on Object catch (e, st)`: önce `recordError`, sonra `ErrorMessageMapper`.
- [ ] Servisler hata yutmuyor; best-effort akışlar raporluyor.
- [ ] Yeni hata tipi mapper'da ve TR / EN mesajı var.

**Veri & güvenlik**
- [ ] Firebase yalnızca `product/services/` (+ `init/firebase/`) altında.
- [ ] Yeni Firestore yolu / alanı varsa `firestore.rules` güncellenmiş (sahiplik, yalnızca ekleme, alan doğrulama).
- [ ] Demo (`Local*Service`) ve canlı (`Firestore*Service`) uygulamalar aynı davranıyor.

**UI & metin**
- [ ] § 9A ortak katman kullanılıyor; yeni ihtiyaç önce ortak katmana eklenmiş.
- [ ] Animasyon gerçek duruma bağlı; katsayılar spec dosyalarında; painter ayrı dosyada (§ 2.3, T2).
- [ ] Görünen her metin `LocaleKeys` ile, TR ve EN'de gerçekten çevrilmiş.
- [ ] `build()` 80 satırı geçmiyor.

**Testler**
- [ ] Yeni saf mantık ve cubit akışları için test var (§ 18).

## 4. Rapor

Türkçe yaz. Her bulguda: tıklanabilir konum (`[dosya.dart:42](lib/.../dosya.dart#L42)`), kural (`§ x`), neden sorun olduğu (tek cümle), önerilen düzeltme (ilgili skill tarifine atıfla).

```
## PR Check — <branch / PR #N>

**Sonuç:** ❌ Bloklayıcı var | ⚠️ Düzeltilmeli | ✅ Hazır

| Kontrol | Sonuç |
|---|---|
| Kural denetleyicisi | ✅ / ❌ n hata, m uyarı |
| flutter analyze | ✅ / ❌ |
| flutter test | ✅ / ❌ |
| Format | ✅ / ❌ |
| Generated kod | ✅ / ❌ / atlandı |

### Bloklayıcı
### Düzeltilmeli
### Öneri (en fazla 5)
### Smoke test
```

Seviyeler:
- **Bloklayıcı:** denetleyici / analyze / test / format hatası, senkronsuz generated kod, yutulan hata, eksik Firestore kuralı, eksik dil, dinleme ve seslendirmenin çakışabilmesi.
- **Düzeltilmeli:** yargı kurallarının ihlali.
- **Öneri:** okunabilirlik ve küçük sadeleştirmeler.

## 5. İsteğe bağlı aksiyonlar (yalnızca istenirse)

- **Düzelt:** bulguları düzelt, kontrolleri tekrar çalıştır.
- **GitHub'a yaz:** `gh pr review <N> --comment --body-file <rapor.md>`.
