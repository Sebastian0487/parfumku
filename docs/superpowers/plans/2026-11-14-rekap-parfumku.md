# Tahap 3 — "Rekap Parfumku" Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Rekap bulanan/tahunan ala Wrapped dari data pengguna sendiri, ditampilkan sebagai layar cerita geser dan bisa dibagikan.

**Architecture:** Logika murni di `features/recap/domain/recap.dart` (tanpa I/O); provider merakit input dari repository yang sudah ada; UI `PageView` layar penuh di rute `/rekap`. Tanpa perubahan skema.

**Spec:** `docs/product/changes/2026-11-14-rekap-parfumku.md` (Status: Disetujui).

## Global Constraints

- Tanpa tabel/kolom/paket baru. **Tidak build APK** (aturan pemohon): verifikasi = `flutter analyze` + `flutter test`.
- Hari = tanggal kalender lokal. Kebiasaan siang/malam memakai `wearTime` (aturan 60%) dari `scent_dna.dart`.
- Beranda: tanggal **1–7** menawarkan rekap **bulan lalu** ("Rekap <Bulan> sudah siap! 🎉"); selain itu rekap bulan berjalan.
- Kartu tanpa data dilewati; periode tanpa pemakaian → "Belum ada cukup data untuk periode ini".
- Commit diakhiri `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **Batas periode**: log 31 Okt 23.59 masuk Oktober, 1 Nov 00.00 masuk November; Februari kabisat 29 hari. Test di Task 1.
2. **Rekor beruntun** hanya dihitung di dalam periode (beruntun dari bulan lalu tidak ikut). Test di Task 1.
3. **Periode berjalan**: "hari memakai X dari Y" memakai Y = hari yang sudah lewat (sampai hari ini), bukan seluruh bulan. Test di Task 1.
4. **Dua botol parfum yang sama** dijumlahkan sebagai satu juara. Test di Task 1.
5. **Rekap tahun** menjumlahkan seluruh bulan. Test di Task 1.

---

### Task 1: Logika rekap

**Files:** Create `lib/features/recap/domain/recap.dart` · Test `test/features/recap/recap_test.dart`

**Interfaces (Produces):**
- `class RecapPeriod { final int year; final int? month; DateTime get start; DateTime get end /* eksklusif */; bool contains(DateTime); RecapPeriod get previous; String get label /* "November 2026" | "2026" */; ==/hashCode }` dengan `RecapPeriod.month(int year, int month)`, `RecapPeriod.year(int year)`.
- `class PerfumeUsage { final BottleSnapshot bottle; final double ml; final int sprays; }`
- `class Recap { RecapPeriod period; int sprays; double ml; int daysWorn; int totalDays; int longestStreak; List<PerfumeUsage> top; ScentFamily? topFamily; String? aromaSentence; WearTime wearTime; int bought; int emptied; int sold; int spent; int earned; int tried; int liked; bool get hasUsage; int get net; }`
- `Recap buildRecap({required RecapPeriod period, required List<BottleSnapshot> bottles, required List<UsageEntryWithBottle> usage, required List<PurchaseRecord> purchases, required List<SaleRecord> sales, required List<TryItem> tries, required DateTime now})`
  - `bought` = botol dengan `purchaseDate ?? startedAt` di periode; `emptied` = status `empty` dan `lastUsedAt` di periode; `sold`/`earned` dari penjualan di periode; `spent` dari pembelian di periode; `tried` = `triedAt` di periode, `liked` = di antaranya verdict `like`.
  - `top` = maks 3 per **parfum** (ml turun); `topFamily` dari `familyShares` accords dibobot ml; `aromaSentence` = `dnaSentence(families, wearTime)` atau null.
- `enum RecapCard { opening, total, streak, champions, aroma, habit, collection, money, adventure, closing }`, `List<RecapCard> recapCards(Recap r)` — `streak` bila ≥ 2; `collection` bila `bought+emptied+sold > 0`; `money` bila `spent+earned > 0`; `adventure` bila `tried > 0`; tanpa pemakaian → `[]`.
- `({RecapPeriod period, bool ready}) homeRecapOffer(DateTime now)`.

- [ ] **Step 1: Test gagal** — kasus Review Focus 1–5, plus: total semprot/ml; `recapCards` melewati kartu kosong dan `[]` tanpa pemakaian; `homeRecapOffer(DateTime(2026,12,3))` → November, `ready: true`; `(2026,12,8)` → Desember, `ready: false`; `(2027,1,2)` → Desember 2026.
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementasi. **Step 4:** PASS. Commit `feat: recap logic`.

---

### Task 2: Provider, layar cerita, kartu beranda

**Files:** Create `lib/features/recap/ui/{recap_providers,recap_screen,recap_cards,recap_home_card}.dart` · Modify `lib/app/router.dart` (`/rekap?y=&m=`), `lib/features/home/ui/home_screen.dart` (kartu setelah TodayCard), `lib/core/theme/app_tokens.dart` (`recapBackgrounds` 6 warna) · Test `test/features/recap/recap_screen_test.dart`

**Interfaces:** Consumes Task 1, `watchUsageSince`, `purchasesProvider`, `salesProvider`, `tryItemsProvider`, `bottleSnapshotsProvider`, `shareWidgetImage`. Produces `recapProvider` (`FutureProvider.autoDispose.family<Recap, RecapPeriod>`), `RecapScreen({required RecapPeriod period})`, `RecapHomeCard()`.

- [ ] **Step 1: Test gagal** (DB in-memory): koleksi 2 parfum + log pemakaian bulan ini → `RecapScreen(period: bulan ini)` menampilkan judul periode; geser → kartu total menampilkan jumlah semprot; kartu Uang tidak ada saat tanpa transaksi; tombol `<`/`>` mengganti periode (`>` nonaktif di periode berjalan); periode tanpa log → "Belum ada cukup data untuk periode ini". `RecapHomeCard` menampilkan "Rekap <Bulan>".
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementasi (`PageView` + indikator; kartu penutup dalam `RepaintBoundary` + tombol Bagikan). **Step 4:** analyze bersih, seluruh suite hijau. Commit `feat: recap story screen and home card`.

---

### Task 3: Penutup

- [ ] Isi Bagian 9 PRD, Status `Dikerjakan` (menunggu uji pemohon di emulator). `flutter test` hijau. Commit `docs: tahap 3 results`. **Tanpa build APK.**
