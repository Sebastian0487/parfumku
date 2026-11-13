# MVP Pengelola Koleksi Parfum — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Aplikasi Android offline untuk mencatat koleksi parfum, pemakaian semprot, keseimbangan aroma, botol terbengkalai, rekomendasi (prioritas brand lokal & Timur Tengah), dan pembelian/penjualan.

**Architecture:** Dua database SQLite via drift: **DB pengguna** (baca-tulis) dan **DB katalog** (baca-saja, dibangun sekali oleh skrip Dart dari CSV Kaggle + daftar kurasi, dibundel di `assets/`). Tiap fitur dipecah `data/` (repository) → `domain/` (fungsi Dart murni, dites unit) → `ui/` (widget tipis, hanya membaca provider Riverpod). Semua token tampilan di satu berkas tema.

**Tech Stack:** Flutter 3.44 / Dart 3.12, flutter_riverpod, go_router, drift + drift_flutter (+ drift_dev, build_runner), path_provider, intl, share_plus, file_picker, csv (dev, untuk skrip).

**Spec:** `docs/product/changes/2026-11-13-mvp-pengelola-parfum.md` (Status: Disetujui). Baca spec + plan ini sebelum tiap task.

## Global Constraints

- Android saja; semua fitur jalan **tanpa internet** (mode pesawat).
- Tanpa akun/login, tanpa cloud, tanpa foto botol, tanpa notifikasi, tanpa iOS.
- UI **bahasa Indonesia**; uang **Rupiah**, disimpan sebagai `int` (tanpa desimal), tampil `Rp1.250.000` (`NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0)`).
- Default **0,1 ml/semprot**; input desimal menerima koma **dan** titik.
- Perkiraan habis: jendela **30 hari**; data < **7 hari** → seluruh riwayat + label "perkiraan kasar".
- Accord menumpuk: porsi **≥ 30%** koleksi aktif **dan** rata-rata sisa **≥ 70%**.
- Botol terbengkalai: tanpa pemakaian **≥ 6 bulan** (bisa diatur); "Abaikan" menyembunyikan **3 bulan**.
- Profil aroma: **40% koleksi + 60% pemakaian 30 hari terakhir**; tanpa pemakaian → 100% koleksi.
- Kelompok asal merek: `lokal` · `timurTengah` · `designer` · `niche`; favorit default **lokal + timurTengah**.
- Penjualan hanya **satu botol utuh**; tidak ada decant.
- Layar **tidak** berisi perhitungan; warna/font/jarak/radius hanya dari `lib/core/theme/app_tokens.dart`.
- Satu file satu tanggung jawab; komentar minimal (AGENTS.md).
- Commit diakhiri baris: `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **Hapus log pemakaian / botol tanpa log** → sisa ml dan perkiraan habis tetap konsisten (tak negatif, tak bagi-nol). Test di Task 5.
2. **Input desimal "0,1" / "60,5" / kosong / "abc"** → terurai benar atau ditolak dengan pesan, tidak crash. Test di Task 1.
3. **Baris CSV aneh** (kolom accord kosong, tanda kutip, huruf beraksen "Eau d'Issey", koma desimal "3,6") → dilewati/ditangani, pencarian tak peka aksen. Test di Task 2.
4. **Impor cadangan rusak / dari versi skema lebih baru** → ditolak **tanpa** menghapus data yang ada. Test di Task 12.
5. **Botol terjual/habis** → keluar dari keseimbangan, terbengkalai, profil aroma, dan semprot cepat, tetapi tetap dihitung di keuangan. Test di Task 9 dan 10.

---

## Struktur File

```
lib/
  main.dart                               # bootstrap: ProviderScope + App
  app/app.dart                            # MaterialApp.router + tema + locale id_ID
  app/router.dart                         # go_router: shell 4 tab + rute detail
  app/shell.dart                          # NavigationBar: Beranda, Koleksi, Rekomendasi, Keuangan
  core/theme/app_tokens.dart              # warna, font, spacing, radius (satu-satunya sumber)
  core/theme/app_theme.dart               # ThemeData dari token
  core/widgets/app_card.dart · empty_state.dart · section_header.dart
  core/format/formatters.dart             # rupiah, ml, tanggal, parseDecimal
  core/domain/scent.dart                  # BrandGroup, NoteLayer, AccordWeight, kCommonAccords
  core/catalog/search_key.dart            # foldForSearch (dipakai skrip & app)
  core/catalog/catalog_database.dart      # drift DB katalog (tanpa import flutter)
  core/catalog/catalog_loader.dart        # salin asset → app support dir
  core/catalog/catalog_repository.dart    # search, getById, loadCandidates
  core/db/app_database.dart               # drift DB pengguna + migrasi
  core/db/db_providers.dart               # provider DB & repository
  features/collection/{domain,data,ui}/
  features/usage/{domain,data,ui}/
  features/finance/{domain,data,ui}/
  features/insights/{domain,ui}/          # keseimbangan, terbengkalai, profil aroma
  features/recommendation/{domain,ui}/
  features/home/ui/home_screen.dart
  features/settings/{data,ui}/
  features/backup/data/backup_service.dart
tool/
  build_catalog.dart                      # CSV + kurasi → assets/catalog/catalog.db
  catalog/csv_mapping.dart                # nama kolom CSV (satu tempat)
  catalog/catalog_builder.dart            # logika parsing/normalisasi (dites)
  data/brand_groups.json                  # merek → kelompok (override)
  data/curated.json                       # parfum lokal & Timur Tengah kurasi
  data/raw/                               # CSV Kaggle (gitignored)
assets/catalog/catalog.db
test/  (mencerminkan lib/ dan tool/)
```

---

### Task 1: Fondasi proyek — git, dependensi, tema, router, shell, formatter

**Files:**
- Create: `lib/app/app.dart`, `lib/app/router.dart`, `lib/app/shell.dart`, `lib/core/theme/app_tokens.dart`, `lib/core/theme/app_theme.dart`, `lib/core/widgets/app_card.dart`, `lib/core/widgets/empty_state.dart`, `lib/core/widgets/section_header.dart`, `lib/core/format/formatters.dart`, `lib/core/domain/scent.dart`
- Modify: `lib/main.dart` (ganti seluruhnya), `pubspec.yaml`, `.gitignore` (tambah `tool/data/raw/`)
- Test: `test/core/format/formatters_test.dart`, `test/app/shell_test.dart` (ganti `test/widget_test.dart` bawaan → hapus)

**Interfaces:**
- Produces:
  - `double? parseDecimal(String input)` — terima `"0,1"`, `"0.1"`, spasi di tepi; kosong/tidak valid → `null`.
  - `String formatRupiah(int amount)`, `String formatMl(double ml)` (`"99,6 ml"`, 1 desimal, buang `,0`), `String formatDate(DateTime d)` (`"13 Nov 2026"`).
  - `enum BrandGroup { lokal, timurTengah, designer, niche }` dengan getter `label` (`Lokal`, `Timur Tengah`, `Designer`, `Niche`).
  - `enum NoteLayer { top, middle, base }`.
  - `class AccordWeight { final String accord; final double weight; }` dan `const kAccordRankWeights = [1.0, 0.8, 0.6, 0.4, 0.2]`.
  - `const List<String> kCommonAccords` = citrus, woody, aromatic, fresh spicy, warm spicy, sweet, fruity, floral, white floral, powdery, amber, vanilla, musky, leather, oud, fresh, aquatic, green, earthy, rose, tobacco, lavender.
  - `class AppTokens` (static const warna, `spacingXs..Xl`, `radiusSm/Md/Lg`, `fontFamily`), `ThemeData buildAppTheme()`.
  - Rute: `/` (beranda), `/koleksi`, `/koleksi/tambah`, `/koleksi/:perfumeId`, `/rekomendasi`, `/keuangan`, `/profil-aroma`, `/pengaturan`. Layar yang belum dibuat diisi `EmptyState` sementara.

- [ ] **Step 1:** `git init`, buat `.gitignore` entry `tool/data/raw/`, commit awal kondisi bawaan (`chore: initial flutter scaffold`).
- [ ] **Step 2:** `flutter pub add flutter_riverpod go_router drift drift_flutter path_provider intl share_plus file_picker` dan `flutter pub add --dev drift_dev build_runner csv`. Cek `flutter pub get` sukses.
- [ ] **Step 3: Test gagal** — `formatters_test.dart`:

```dart
expect(parseDecimal('0,1'), 0.1);
expect(parseDecimal(' 60.5 '), 60.5);
expect(parseDecimal(''), isNull);
expect(parseDecimal('abc'), isNull);
expect(parseDecimal('1,2,3'), isNull);
expect(formatMl(99.6), '99,6 ml');
expect(formatMl(100), '100 ml');
expect(formatRupiah(1250000), 'Rp1.250.000');
```
  `shell_test.dart`: pump `App` dalam `ProviderScope`, temukan 4 label tab `Beranda`, `Koleksi`, `Rekomendasi`, `Keuangan`; tap `Koleksi` → judul layar Koleksi tampil.
- [ ] **Step 4:** `flutter test test/core test/app` → FAIL (simbol belum ada).
- [ ] **Step 5:** Implementasi file di atas. `main.dart` memanggil `initializeDateFormatting('id_ID')` sebelum `runApp`. Tema Material 3, `colorScheme` dari seed di `AppTokens`.
- [ ] **Step 6:** `flutter test` → PASS; `flutter analyze` → No issues.
- [ ] **Step 7:** Commit `feat: app foundation (theme tokens, router shell, formatters)`.

---

### Task 2: Pembangun katalog — skema DB katalog + skrip CSV → SQLite

**Files:**
- Create: `lib/core/catalog/catalog_database.dart`, `lib/core/catalog/search_key.dart`, `tool/catalog/csv_mapping.dart`, `tool/catalog/catalog_builder.dart`, `tool/build_catalog.dart`, `tool/data/brand_groups.json`, `tool/data/curated.json` (isi `[]` dulu)
- Test: `test/tool/catalog_builder_test.dart`, `test/tool/fixtures/sample.csv`, `test/core/catalog/search_key_test.dart`

**Interfaces:**
- Consumes: `BrandGroup`, `NoteLayer`, `kAccordRankWeights` (Task 1).
- Produces:
  - Tabel drift `CatalogPerfumes` (`id` int PK, `name`, `brand`, `country` nullable, `gender` nullable text `male|female|unisex`, `year` int?, `ratingValue` real?, `ratingCount` int default 0, `brandGroup` text (nama enum), `isCurated` bool, `isPopular` bool, `popularityScore` real 0..1, `searchKey` text terindeks), `CatalogAccords` (`perfumeId`, `accord`, `weight`), `CatalogNotes` (`perfumeId`, `note`, `layer`), `CatalogMeta` (`key`, `value`) berisi `version`.
  - `class CatalogDatabase extends _$CatalogDatabase` — konstruktor `CatalogDatabase(QueryExecutor e)`. **Tanpa import flutter** (dipakai skrip Dart VM).
  - `String foldForSearch(String s)` — huruf kecil, aksen dilipat (é→e, ü→u, dst.), tanda hubung/tanda baca → spasi, spasi tunggal.
  - `class RawCatalogRow { name, brand, country, gender, year, ratingValue, ratingCount, accords: List<String> (urut), notes: Map<NoteLayer, List<String>> }`
  - `RawCatalogRow? parseCsvRow(Map<String, String> row)` — `null` bila nama/merek kosong.
  - `BrandGroup resolveBrandGroup(String brand, String? country, Map<String, BrandGroup> overrides)` — override dulu (kunci `foldForSearch(brand)`); lalu negara `Indonesia` → lokal; `United Arab Emirates`, `Saudi Arabia`, `Kuwait`, `Oman`, `Qatar`, `Bahrain` → timurTengah; selain itu → designer.
  - `void assignPopularity(List<BuiltPerfume> items)` — per `brandGroup`, urutkan `ratingCount`; `popularityScore` = persentil (0..1); `isPopular` = persentil ≥ 0.6 **dan** `ratingCount` ≥ 10. Entri kurasi: `isPopular` dari JSON, `popularityScore` = 1.0 bila populer, 0.5 bila tidak.
  - CLI: `dart run tool/build_catalog.dart tool/data/raw/<file>.csv` → menulis `assets/catalog/catalog.db`, versi `kCatalogVersion` (const int di `catalog_database.dart`, mulai `1`).

- [ ] **Step 1: Cek dataset nyata.** Bila `tool/data/raw/` kosong, **berhenti dan minta pemohon** mengunduh dataset Kaggle "Fragrantica.com Fragrance Dataset" (berkas `fra_cleaned.csv`) ke folder itu. Baca baris header dan 3 baris pertama; catat pemisah (dugaan `;`), encoding (dugaan latin-1), format nama (dugaan huruf kecil + tanda hubung), format rating (dugaan koma desimal), nama kolom accords (dugaan `mainaccord1..5`). Tulis nama kolom **yang terbukti** ke `csv_mapping.dart`. Bila dataset berbeda total, laporkan ke pemohon sebelum lanjut.
- [ ] **Step 2:** Buat `sample.csv` (6 baris, format sama dengan header nyata) berisi: baris normal, baris accord kosong, nama ber-aksen + kutip, rating `"3,6"`, merek negara Indonesia, merek negara UAE.
- [ ] **Step 3: Test gagal:**

```dart
expect(foldForSearch("Eau d'Issey Pour Homme"), 'eau d issey pour homme');
expect(foldForSearch('Côte-d’Azur'), 'cote d azur');
// parseCsvRow
expect(row.name, 'Sauvage');            // "sauvage" → judul
expect(row.ratingValue, 3.6);
expect(row.accords.first, 'citrus');
expect(rowWithoutAccords!.accords, isEmpty);   // tetap diterima (bisa dicari)
expect(parseCsvRow({'Perfume': '', 'Brand': 'x'}), isNull);
// resolveBrandGroup
expect(resolveBrandGroup('HMNS', 'Indonesia', {}), BrandGroup.lokal);
expect(resolveBrandGroup('Afnan', 'United Arab Emirates', {}), BrandGroup.timurTengah);
expect(resolveBrandGroup('Creed', 'France', {'creed': BrandGroup.niche}), BrandGroup.niche);
expect(resolveBrandGroup('Dior', 'France', {}), BrandGroup.designer);
// assignPopularity: 10 item satu grup ratingCount 1..100 → 4 teratas isPopular
// baris dengan ratingCount < 10 tidak pernah populer
```
- [ ] **Step 4:** `flutter test test/tool test/core/catalog` → FAIL.
- [ ] **Step 5:** Implementasi. Dekode bytes: coba `utf8.decode`, gagal → `latin1.decode`. Accords dibobot `kAccordRankWeights` sesuai urutan. Notes dipecah koma, di-trim, huruf kecil. `brand_groups.json` berisi daftar merek niche umum (mis. Creed, Le Labo, Maison Francis Kurkdjian, Byredo, Tom Ford Private Blend, Amouage, Initio, Parfums de Marly, Xerjoff, Nishane, Kilian, Diptyque, Memo, Frederic Malle, Roja Dove) → `niche`, serta merek lokal/Timur Tengah yang negaranya mungkin salah tercatat (HMNS, Mykonos, Velixir, Saff & Co → `lokal`; Afnan, Khadlaj, Zimaya, Ahmed Al Maghribi, Lattafa, Armaf, Rasasi, Al Haramain, Maison Alhambra, Swiss Arabian → `timurTengah`). Kurasi dari `curated.json` ditambahkan setelah CSV; bila nama+merek (dilipat) sudah ada di CSV, entri kurasi **menggantikan** accords/notes dan memaksa `isCurated = true`.
- [ ] **Step 6:** `flutter test` → PASS. Jalankan skrip pada CSV nyata → cetak ringkasan (jumlah baris, dilewati, per grup, populer per grup). Pastikan `assets/catalog/catalog.db` < 30 MB. *Bila `sqlite3` gagal dimuat di Windows: letakkan `sqlite3.dll` (64-bit, sqlite.org) di PATH; catat di `docs/ops/deployment.md`.*
- [ ] **Step 7:** Daftarkan `assets/catalog/` di `pubspec.yaml`. Commit `feat: catalog builder from Kaggle CSV` (sertakan `catalog.db`).

---

### Task 3: Daftar kurasi parfum lokal & Timur Tengah *(butuh tinjauan pemohon)*

**Files:**
- Modify: `tool/data/curated.json`, `assets/catalog/catalog.db` (bangun ulang)
- Test: `test/tool/curated_json_test.dart`

**Interfaces:**
- Consumes: format kurasi yang dibaca `catalog_builder.dart` (Task 2).
- Produces: entri JSON `{ "name", "brand", "group": "lokal|timurTengah", "gender": "male|female|unisex", "accords": [urut, maks 5, nama dari kCommonAccords bila cocok], "notes": {"top": [], "middle": [], "base": []}, "popular": bool, "source": "<url>" }`.

- [ ] **Step 1: Test gagal** — tiap entri: `name`, `brand`, `group` valid, `accords` 1–5 item, `source` diawali `https://`; tidak ada duplikat `foldForSearch(name+brand)`.
- [ ] **Step 2:** Cek katalog: parfum mana dari merek lokal (HMNS, Mykonos, Velixir, + yang populer lain di Indonesia) dan Timur Tengah (Afnan, Khadlaj, Zimaya, Ahmed Al Maghribi, Lattafa, dll.) **belum ada** atau tanpa accords.
- [ ] **Step 3:** Isi ±40–60 entri yang belum ada, notes/accords **hanya dari sumber publik** (situs resmi merek, Parfumo, toko resmi), `source` wajib. Jangan mengarang notes; bila sumber tak ada, jangan masukkan.
- [ ] **Step 4:** Test → PASS. Bangun ulang katalog.
- [ ] **Step 5: CHECKPOINT pemohon** — kirim daftar (merek, nama, populer ya/tidak) ke pemohon; terapkan koreksinya (tambah/hapus/ubah `popular`).
- [ ] **Step 6:** Commit `feat: curated local & middle-east perfumes`.

---

### Task 4: Katalog di aplikasi — salin asset, pencarian, kandidat

**Files:**
- Create: `lib/core/catalog/catalog_loader.dart`, `lib/core/catalog/catalog_repository.dart`, `lib/core/db/db_providers.dart` (bagian katalog)
- Test: `test/core/catalog/catalog_repository_test.dart`

**Interfaces:**
- Consumes: `CatalogDatabase`, `foldForSearch` (Task 2).
- Produces:
  - `Future<File> ensureCatalogFile()` — salin `assets/catalog/catalog.db` ke `getApplicationSupportDirectory()/catalog_v$kCatalogVersion.db` bila belum ada; hapus `catalog_v*.db` versi lain.
  - `class CatalogPerfume { id, name, brand, gender, brandGroup, ratingCount, popularityScore, isPopular, List<AccordWeight> accords, Map<NoteLayer, List<String>> notes }`
  - `CatalogRepository(CatalogDatabase db)`:
    - `Future<List<CatalogPerfume>> search(String query, {int limit = 30})` — tiap kata dari `foldForSearch(query)` harus `LIKE %kata%` pada `searchKey`; urut `ratingCount` turun; query < 2 huruf → `[]`.
    - `Future<CatalogPerfume?> getById(int id)`
    - `Future<List<CatalogPerfume>> loadRecommendationCandidates()` — hanya `isPopular = true` dan punya ≥ 1 accord.
    - `Future<List<String>> allAccords()` — accord unik urut frekuensi (untuk input manual).
  - `final catalogRepositoryProvider = FutureProvider<CatalogRepository>`.

- [ ] **Step 1: Test gagal** (DB in-memory, isi 4 baris uji): `search('sauvage')` → Sauvage; `search('dior sauv')` → Sauvage; `search('cote')` cocok dengan "Côte"; `search('s')` → kosong; `loadRecommendationCandidates()` tidak memuat baris `isPopular = false`.
- [ ] **Step 2:** `flutter test test/core/catalog` → FAIL.
- [ ] **Step 3:** Implementasi.
- [ ] **Step 4:** Test → PASS. Commit `feat: catalog repository and asset loader`.

---

### Task 5: DB pengguna, koleksi, dan matematika pemakaian

**Files:**
- Create: `lib/core/db/app_database.dart`, `lib/features/collection/domain/collection_models.dart`, `lib/features/collection/data/collection_repository.dart`, `lib/features/usage/domain/usage_math.dart`, `lib/features/usage/domain/depletion.dart`, `lib/features/usage/data/usage_repository.dart`, `lib/features/settings/data/settings_repository.dart`
- Modify: `lib/core/db/db_providers.dart`
- Test: `test/features/usage/usage_math_test.dart`, `test/features/usage/depletion_test.dart`, `test/features/collection/collection_repository_test.dart`

**Interfaces:**
- Consumes: `AccordWeight`, `BrandGroup`, `NoteLayer` (Task 1).
- Produces:
  - Tabel drift (DB pengguna, `schemaVersion = 1`, `MigrationStrategy` disiapkan):
    - `Perfumes`: `id`, `name`, `brand`, `catalogId` int?, `gender` text?, `brandGroup` text, `createdAt`.
    - `PerfumeAccords`: `perfumeId`, `accord`, `weight`. `PerfumeNotes`: `perfumeId`, `note`, `layer`.
    - `Bottles`: `id`, `perfumeId`, `sizeMl` real, `initialMl` real, `mlPerSpray` real default 0.1, `startedAt`, `status` text `active|empty|sold`, `purchasePrice` int?, `purchaseDate` datetime?, `store` text?, `ignoredUntil` datetime?.
    - `UsageLogs`: `id`, `bottleId`, `sprays` int, `ml` real, `usedAt`.
    - `Calibrations`: `id`, `bottleId`, `measuredMl` real, `mlPerSprayAfter` real, `at`.
    - `Sales`: `id`, `bottleId` (unik), `price` int, `soldAt`, `remainingMlAtSale` real, `note` text?.
    - `Settings`: `key` PK, `value` text.
  - `enum BottleStatus { active, empty, sold }`.
  - `class UsageEntry { int id; int sprays; double ml; DateTime usedAt; }`
  - `class BottleSnapshot { int bottleId; int perfumeId; String perfumeName; String brand; BrandGroup brandGroup; int? catalogId; double sizeMl; double remainingMl; double mlPerSpray; BottleStatus status; DateTime startedAt; DateTime? lastUsedAt; DateTime? ignoredUntil; int? purchasePrice; DateTime? purchaseDate; List<AccordWeight> accords; Map<NoteLayer, List<String>> notes; }`
  - `usage_math.dart`:
    - `double spraysToMl(int sprays, double mlPerSpray)`
    - `double computeRemainingMl({required double baselineMl, required DateTime baselineAt, required List<UsageEntry> logs})` — `max(0, baselineMl − Σ ml log dengan usedAt ≥ baselineAt)`. Baseline = kalibrasi terakhir (`measuredMl`, `at`) atau (`initialMl`, `startedAt`).
    - `double? recalibratedMlPerSpray({required double baselineMl, required double measuredMl, required int spraysSinceBaseline})` — `(baselineMl − measuredMl) / spraysSinceBaseline`; `null` bila semprot 0 atau hasil ≤ 0 (pertahankan nilai lama).
  - `depletion.dart`: `class DepletionEstimate { int daysLeft; DateTime date; bool rough; }`, `DepletionEstimate? estimateDepletion({required double remainingMl, required List<UsageEntry> logs, required DateTime now})`.
  - `CollectionRepository(AppDatabase db)`:
    - `Future<int> addPerfume({required String name, required String brand, int? catalogId, String? gender, required BrandGroup brandGroup, required List<String> accordsOrdered, required Map<NoteLayer, List<String>> notes})` — bobot dari `kAccordRankWeights`.
    - `Future<int> addBottle({required int perfumeId, required double sizeMl, required double initialMl, double mlPerSpray = 0.1, required DateTime startedAt, int? purchasePrice, DateTime? purchaseDate, String? store})`
    - `Stream<List<BottleSnapshot>> watchBottleSnapshots()` — semua status; sisa dihitung via `computeRemainingMl`.
    - `Stream<List<UsageEntry>> watchUsage(int bottleId)`, `Stream<List<UsageEntryWithBottle>> watchUsageSince(DateTime since)` (`UsageEntryWithBottle { UsageEntry entry; int bottleId; int perfumeId; }`).
    - `Future<void> setStatus(int bottleId, BottleStatus s)`, `Future<void> ignoreUntil(int bottleId, DateTime until)`, `Future<void> deletePerfume(int perfumeId)` (cascade).
  - `UsageRepository(AppDatabase db)`: `Future<void> logSprays(int bottleId, int sprays, {DateTime? at})` (ml = `spraysToMl` × `mlPerSpray` saat ini), `Future<void> deleteLog(int logId)`, `Future<void> calibrate(int bottleId, double measuredMl)` (simpan kalibrasi + perbarui `mlPerSpray` bila `recalibratedMlPerSpray` ≠ null).
  - `SettingsRepository`: `Stream<Set<BrandGroup>> watchFavoriteGroups()` (default lokal+timurTengah), `setFavoriteGroups`, `Stream<int> watchIdleMonths()` (default 6), `setIdleMonths`.
  - Provider: `appDatabaseProvider`, `collectionRepositoryProvider`, `usageRepositoryProvider`, `settingsRepositoryProvider`, `bottleSnapshotsProvider` (`StreamProvider<List<BottleSnapshot>>`).

- [ ] **Step 1: Test gagal** `usage_math_test.dart`:

```dart
expect(spraysToMl(4, 0.1), closeTo(0.4, 1e-9));
expect(computeRemainingMl(baselineMl: 100, baselineAt: t0, logs: [log(4 sprays, 0.4 ml, t1)]), closeTo(99.6, 1e-9));
expect(computeRemainingMl(baselineMl: 1, baselineAt: t0, logs: [log(ml: 5, t1)]), 0);        // tidak negatif
expect(computeRemainingMl(baselineMl: 60, baselineAt: t2, logs: [log(ml: 5, t1)]), 60);       // log sebelum kalibrasi diabaikan
expect(computeRemainingMl(baselineMl: 100, baselineAt: t0, logs: []), 100);
expect(recalibratedMlPerSpray(baselineMl: 100, measuredMl: 60, spraysSinceBaseline: 200), closeTo(0.2, 1e-9));
expect(recalibratedMlPerSpray(baselineMl: 100, measuredMl: 60, spraysSinceBaseline: 0), isNull);
expect(recalibratedMlPerSpray(baselineMl: 50, measuredMl: 60, spraysSinceBaseline: 10), isNull);
```
  `depletion_test.dart`: tanpa log → `null`; log total 0 ml → `null`; 30 hari riwayat 1 ml/hari, sisa 60 → `daysLeft == 60`, `rough == false`; riwayat 3 hari 3 ml, sisa 30 → `rough == true`, `daysLeft == 30`; log lebih tua dari 30 hari tidak dihitung saat riwayat ≥ 7 hari.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi `estimateDepletion`:

```
spanDays = max(1, now.difference(earliestLog.usedAt).inDays)
if spanDays < 7: rate = Σml(all) / spanDays; rough = true
else:            rate = Σml(usedAt > now-30d) / min(30, spanDays); rough = false
rate <= 0 → null
daysLeft = (remainingMl / rate).ceil(); date = now + daysLeft
```
- [ ] **Step 4:** Test repository (`NativeDatabase.memory()`): botol 100 ml → `logSprays(4)` → snapshot `remainingMl == 99.6`; `deleteLog` → 100; `calibrate(60)` setelah 200 semprot → `remainingMl == 60`, `mlPerSpray == 0.2`; botol tanpa log → `lastUsedAt == null`.
- [ ] **Step 5:** `dart run build_runner build --delete-conflicting-outputs`; implementasi; `flutter test` → PASS.
- [ ] **Step 6:** Commit `feat: user database, collection & usage math`.

---

### Task 6: UI koleksi — daftar, tambah (katalog/manual), detail

**Files:**
- Create: `lib/features/collection/ui/collection_screen.dart`, `add_perfume_screen.dart`, `perfume_detail_screen.dart`, `bottle_form.dart`, `accord_picker.dart`
- Modify: `lib/app/router.dart` (ganti placeholder)
- Test: `test/features/collection/add_perfume_screen_test.dart`

**Interfaces:**
- Consumes: `CatalogRepository.search/allAccords` (Task 4), `CollectionRepository`, `bottleSnapshotsProvider` (Task 5), formatter (Task 1).
- Produces: `PerfumeDetailScreen(perfumeId)` dengan slot untuk `SprayCounter` (Task 7) dan tombol **Jual** (Task 8).

- [ ] **Step 1: Test gagal** (repository dipalsukan via override provider): ketik "sauv" → hasil "Sauvage" muncul → tap → form botol (ukuran default kosong, ml/semprot "0,1") → isi 100 → simpan → `addPerfume` dipanggil dengan `catalogId` dan accords katalog. Mode manual: tombol "Tidak ketemu? Tambah manual" → isi nama, merek, kelompok asal, pilih accords berurutan (maks 5) → simpan.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Daftar koleksi: botol `active` dikelompokkan per parfum; tab/filter "Habis & Terjual". Kartu menampilkan sisa (`formatMl` + bar persentase). Parfum manual tanpa accords diberi label "Lengkapi notes". Input angka memakai `parseDecimal` dan menampilkan pesan error bila `null`. Sisa awal default = ukuran.
- [ ] **Step 4:** Test → PASS; `flutter analyze` bersih. Commit `feat: collection screens`.

---

### Task 7: UI pemakaian — tombol Semprot, riwayat, kalibrasi, perkiraan habis

**Files:**
- Create: `lib/features/usage/ui/spray_counter.dart`, `usage_history.dart`, `calibrate_dialog.dart`, `depletion_label.dart`, `lib/features/usage/ui/usage_providers.dart`
- Modify: `lib/features/collection/ui/perfume_detail_screen.dart` (pasang komponen)
- Test: `test/features/usage/spray_counter_test.dart`

**Interfaces:**
- Consumes: `UsageRepository`, `watchUsage`, `estimateDepletion` (Task 5).
- Produces:
  - `SprayCounter({required void Function(int sprays, DateTime at) onSave, required double mlPerSpray})` — tombol besar **Semprot** (+1), tombol −1 (min 0), teks `"4 semprot ≈ 0,4 ml"`, pilih tanggal-jam (default sekarang, tidak sebelum `startedAt`), **Simpan** nonaktif saat 0.
  - `Future<void> showSprayCounterSheet(BuildContext, BottleSnapshot)` — dipakai juga oleh beranda (Task 11).
  - `depletionProvider(bottleId)` → `DepletionEstimate?`.

- [ ] **Step 1: Test gagal:** tap Semprot 4× → teks `4 semprot ≈ 0,4 ml`; tap −1 → 3; tap Simpan → `onSave(3, _)`; awal Simpan nonaktif.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Setelah simpan: bila sisa menjadi 0 → dialog "Botol habis? Tandai habis" (`setStatus(empty)`). Label perkiraan: `"±4 bulan lagi (Mar 2027)"` (≥ 60 hari → bulan, selain itu hari), tambah `"(perkiraan kasar)"` bila `rough`, `"Belum bisa diperkirakan"` bila `null`. Riwayat: daftar log (tanggal, semprot, ml), geser/hapus dengan konfirmasi. Kalibrasi: dialog "Sisa sekarang kira-kira (ml)" → `calibrate`.
- [ ] **Step 4:** Test → PASS. Uji manual di emulator: 4 semprot pada botol 100 ml → sisa 99,6 ml. Commit `feat: spray logging, history, calibration`.

---

### Task 8: Keuangan — ringkasan, jual botol, layar keuangan

**Files:**
- Create: `lib/features/finance/domain/finance_summary.dart`, `lib/features/finance/data/finance_repository.dart`, `lib/features/finance/ui/finance_screen.dart`, `sell_bottle_sheet.dart`
- Modify: `perfume_detail_screen.dart` (tombol Jual), `lib/app/router.dart`
- Test: `test/features/finance/finance_summary_test.dart`, `test/features/finance/finance_repository_test.dart`

**Interfaces:**
- Consumes: `BottleSnapshot`, tabel `Sales` (Task 5).
- Produces:
  - `class PurchaseRecord { int bottleId; String label; int price; DateTime date; double sizeMl; }`, `class SaleRecord { int bottleId; String label; int price; DateTime date; double remainingMlAtSale; }`
  - `class FinanceSummary { int totalSpent; int totalSold; int net; }` (`net = totalSpent − totalSold`)
  - `FinanceSummary summarize(List<PurchaseRecord> p, List<SaleRecord> s, {int? year, int? month})`
  - `double? pricePerMl(int? price, double sizeMl)` — `null` bila harga null atau ukuran ≤ 0.
  - `FinanceRepository`: `Future<void> sellBottle(int bottleId, {required int price, required DateTime soldAt, String? note})` — dalam satu transaksi: simpan `Sales` (sisa saat ini) + status `sold`; botol yang sudah terjual → `StateError`. `Stream<List<PurchaseRecord>> watchPurchases()`, `Stream<List<SaleRecord>> watchSales()`.
  - `monthSpendingProvider` (`FinanceSummary` bulan berjalan) — dipakai beranda.

- [ ] **Step 1: Test gagal:** dua pembelian 500.000 + 750.000, satu penjualan 300.000 → `totalSpent 1250000`, `totalSold 300000`, `net 950000`; filter bulan hanya menghitung bulan itu; pembelian tanpa harga tidak dihitung; `pricePerMl(1000000, 100) == 10000`; `pricePerMl(null, 100) == null`. Repository: `sellBottle` → status `sold`, `remainingMlAtSale` = sisa; menjual ulang → `throwsStateError`; botol terjual tetap muncul di `watchPurchases`.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Layar: kartu total belanja / penjualan / bersih, pemilih Bulan ini · Tahun ini · Semua, daftar transaksi gabungan urut tanggal, harga per ml di tiap pembelian. Sheet Jual: harga (Rp), tanggal, catatan, menampilkan sisa ml.
- [ ] **Step 4:** Test → PASS. Commit `feat: purchases, bottle sale, finance screen`.

---

### Task 9: Wawasan — accord menumpuk, botol terbengkalai, profil aroma

**Files:**
- Create: `lib/features/insights/domain/accord_balance.dart`, `idle_bottles.dart`, `lib/features/insights/ui/balance_card.dart`, `idle_bottle_card.dart`, `scent_profile_screen.dart`, `insights_providers.dart`
- Test: `test/features/insights/accord_balance_test.dart`, `test/features/insights/idle_bottles_test.dart`

**Interfaces:**
- Consumes: `BottleSnapshot`, `SettingsRepository.watchIdleMonths`, `CollectionRepository.ignoreUntil` (Task 5), `kCommonAccords` (Task 1), `showSprayCounterSheet` (Task 7), sheet Jual (Task 8).
- Produces:
  - `class AccordSurplus { String accord; int bottleCount; double share; double avgRemainingFraction; List<String> suggestedAccords; }`
  - `List<AccordSurplus> findSurplusAccords(List<BottleSnapshot> bottles)` — hanya `status == active`; minimal **3** botol aktif (di bawah itu → `[]`; keputusan agent agar 1–2 botol tidak selalu "menumpuk"); kelompokkan per accord utama (bobot tertinggi); `share ≥ 0.30` dan rata-rata `remainingMl/sizeMl ≥ 0.70`; `suggestedAccords` = 2 accord `kCommonAccords` dengan kemunculan paling sedikit (accord apa pun di botol aktif), seri → urutan `kCommonAccords`.
  - `Map<String, double> accordShares(List<BottleSnapshot>)` — porsi accord utama botol aktif (untuk layar profil aroma).
  - `class IdleBottle { BottleSnapshot bottle; int monthsIdle; }`
  - `List<IdleBottle> findIdleBottles(List<BottleSnapshot> bottles, {required DateTime now, required int idleMonths})` — aktif saja; acuan `lastUsedAt ?? startedAt`; terbengkalai bila acuan ≤ `DateTime(now.year, now.month - idleMonths, now.day)`; lewati bila `ignoredUntil` > now; `monthsIdle` = bulan kalender penuh; urut paling lama dulu.
  - `surplusProvider`, `idleBottlesProvider`.

- [ ] **Step 1: Test gagal** `accord_balance_test.dart`: 5 botol aktif, 2 citrus sisa 85%/80% → citrus (share 0,4, rata 0,825) muncul dengan 2 saran yang bukan citrus; 2 citrus sisa 50% → tidak muncul; 2 botol aktif → `[]`; botol citrus `sold`/`empty` tidak dihitung.
  `idle_bottles_test.dart`: dipakai terakhir 12 bulan lalu → `monthsIdle == 12`; 5 bulan lalu (ambang 6) → tidak; belum pernah dipakai, `startedAt` 7 bulan lalu → ya; `ignoredUntil` besok → tidak; status `sold` → tidak.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Kartu keseimbangan: `"Koleksi citrus Anda menumpuk (2 botol, rata-rata sisa 83%). Habiskan dulu, atau coba aroma lain seperti: woody, gourmand."` Kartu terbengkalai: `"<Nama> belum dipakai 12 bulan, sisa 90 ml. Pakai atau jual?"` + tombol **Semprot**, **Jual**, **Abaikan** (`ignoreUntil(now + 3 bulan)`). Layar profil aroma: daftar accord + bar persentase dari `accordShares`.
- [ ] **Step 4:** Test → PASS. Commit `feat: accord balance, idle bottles, scent profile`.

---

### Task 10: Rekomendasi — profil aroma, skor, dua tab

**Files:**
- Create: `lib/features/recommendation/domain/scent_profile.dart`, `recommender.dart`, `lib/features/recommendation/ui/recommendation_screen.dart`, `recommendation_providers.dart`
- Modify: `lib/app/router.dart`
- Test: `test/features/recommendation/scent_profile_test.dart`, `test/features/recommendation/recommender_test.dart`

**Interfaces:**
- Consumes: `BottleSnapshot`, `watchUsageSince`, `SettingsRepository.watchFavoriteGroups` (Task 5), `CatalogPerfume`, `loadRecommendationCandidates` (Task 4).
- Produces:
  - `class ScentProfile { Map<String,double> accords; Map<String,double> notes; }` (masing-masing dinormalisasi jumlah = 1).
  - `ScentProfile buildScentProfile({required List<BottleSnapshot> bottles, required List<UsageEntryWithBottle> recentUsage})` — koleksi: Σ bobot accord tiap botol aktif; pemakaian: Σ (ml × bobot accord) dari log 30 hari; hasil `0.4·koleksi + 0.6·pemakaian`, atau koleksi saja bila Σ ml = 0. Notes: sama, bobot 1 per note.
  - `class Recommendation { CatalogPerfume perfume; double score; String reason; }`
  - `List<Recommendation> recommendSimilar({required ScentProfile profile, required List<CatalogPerfume> candidates, required List<BottleSnapshot> owned, required List<UsageEntryWithBottle> last7Days, required Set<BrandGroup> favorites, String? gender, BrandGroup? groupFilter, int limit = 30})`
  - `List<Recommendation> recommendNew({...sama..., required List<String> rareAccords})`
  - `List<String> rareAccords(ScentProfile p)` — 3 accord `kCommonAccords` dengan porsi terkecil di profil (0 dulu).
  - Skor serupa: `0.75·cosine(accords) + 0.25·cosine(notes) + (favorit ? 0.15 : 0)`. Skor baru: `popularityScore + (favorit ? 0.3 : 0)`, kandidat hanya yang accord utamanya ∈ `rareAccords`.
  - Pengecualian: `catalogId` yang dimiliki, **dan** kecocokan `foldForSearch(name+brand)` dengan parfum manual milik pengguna (semua status, termasuk terjual).
  - Alasan serupa: parfum milik pengguna dengan cosine accord tertinggi terhadap kandidat; bila dipakai dalam 7 hari terakhir → `"Mirip <X> yang sering Anda pakai minggu ini (<a1>, <a2>)"`, selain itu `"Mirip <X> di koleksi Anda (<a1>, <a2>)"` — a1/a2 = 2 accord bersama berbobot tertinggi. Alasan baru: `"Aroma <accord> masih jarang di koleksi Anda"`.
  - Perhitungan dijalankan di `Isolate.run`.

- [ ] **Step 1: Test gagal** `scent_profile_test.dart`: 2 botol (A citrus, B woody), tanpa pemakaian → citrus 0,5 / woody 0,5; pemakaian 30 hari hanya B → woody = 0,4·0,5 + 0,6·1 = 0,8; botol `sold` tidak masuk koleksi.
  `recommender_test.dart`: kandidat yang `catalogId`-nya dimiliki tidak muncul; parfum manual "HMNS Orgsm" milik pengguna menyingkirkan kandidat katalog "Orgsm"/"HMNS"; dua kandidat identik beda grup → yang favorit di atas; kandidat non-favorit dengan cosine 1,0 tetap mengalahkan favorit dengan cosine 0,3; filter gender bekerja; alasan menyebut parfum yang dipakai minggu ini; `recommendNew` hanya berisi accord utama ∈ `rareAccords`; koleksi kosong → `[]`.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Layar: tab **Sesuai seleramu** / **Coba yang baru**, chip filter gender & kelompok asal, kartu (nama, merek, label kelompok, accords teratas, alasan). Koleksi kosong → `EmptyState` "Tambah minimal 1 parfum dulu".
- [ ] **Step 4:** Test → PASS. Uji manual dengan katalog nyata: rekomendasi teratas didominasi Lokal/Timur Tengah. Commit `feat: recommendations`.

---

### Task 11: Beranda

**Files:**
- Create: `lib/features/home/ui/home_screen.dart`, `lib/features/home/ui/home_providers.dart`
- Modify: `lib/app/router.dart`
- Test: `test/features/home/home_providers_test.dart`

**Interfaces:**
- Consumes: `bottleSnapshotsProvider`, `watchUsageSince` (Task 5), `showSprayCounterSheet`, `depletionProvider` (Task 7), `monthSpendingProvider` (Task 8), `surplusProvider`, `idleBottlesProvider`, kartu wawasan (Task 9).
- Produces:
  - `List<BottleSnapshot> quickSprayOrder(List<BottleSnapshot>, List<UsageEntryWithBottle> last30Days)` — aktif saja, urut ml terbanyak 30 hari, lalu nama.
  - `List<BottleSnapshot> almostEmpty(List<BottleSnapshot>, Map<int, DepletionEstimate?>)` — aktif dan (`remainingMl/sizeMl ≤ 0.15` atau `daysLeft ≤ 30`) *(ambang = keputusan agent)*.

- [ ] **Step 1: Test gagal:** `quickSprayOrder` tidak memuat botol `sold`/`empty` dan menempatkan yang paling sering dipakai di depan; `almostEmpty` memuat botol sisa 10% dan botol `daysLeft 20`.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Urutan beranda: **Semprot cepat** (chip horizontal → tap → sheet Semprot; total ≤ 3 ketukan: chip, Semprot, Simpan), kartu terbengkalai, kartu keseimbangan (tap → profil aroma), hampir habis, paling sering dipakai minggu ini, pengeluaran bulan ini. Ikon pengaturan di app bar. Koleksi kosong → ajakan "Tambah parfum pertama".
- [ ] **Step 4:** Test → PASS. Commit `feat: home dashboard`.

---

### Task 12: Pengaturan & cadangan (ekspor/impor)

**Files:**
- Create: `lib/features/backup/data/backup_service.dart`, `lib/features/settings/ui/settings_screen.dart`
- Modify: `lib/app/router.dart`
- Test: `test/features/backup/backup_service_test.dart`

**Interfaces:**
- Consumes: `AppDatabase`, `SettingsRepository` (Task 5).
- Produces:
  - `BackupService(AppDatabase db)`: `Future<String> exportJson()` → `{"app": "parfum", "schemaVersion": <db.schemaVersion>, "exportedAt": ISO8601, "tables": {"perfumes": [...], "perfume_accords": [...], "perfume_notes": [...], "bottles": [...], "usage_logs": [...], "calibrations": [...], "sales": [...], "settings": [...]}}`; `Future<void> importJson(String json)` — validasi penuh **sebelum** menulis; lalu satu transaksi: hapus semua tabel, sisipkan semua.
  - `class BackupFormatException implements Exception { String message; }` — dilempar untuk JSON tak valid, `app` ≠ `"parfum"`, `schemaVersion` > versi saat ini, atau tabel/kolom wajib hilang.
  - Layar pengaturan: pilih kelompok favorit (multi-chip), ambang terbengkalai (3/6/9/12 bulan), **Ekspor cadangan** (tulis ke temp `parfum-cadangan-YYYYMMDD.json` → `share_plus`), **Impor cadangan** (`file_picker` → konfirmasi "Data sekarang akan diganti" → `importJson`).

- [ ] **Step 1: Test gagal** (DB in-memory): isi 1 parfum, 1 botol, 2 log, 1 penjualan → `exportJson` → DB baru → `importJson` → isi sama persis; `importJson('bukan json')` → `throwsA(isA<BackupFormatException>())` dan data lama **tetap**; `schemaVersion: 99` → ditolak, data lama tetap; `app: "lain"` → ditolak.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi.
- [ ] **Step 4:** Test → PASS. Commit `feat: settings and backup export/import`.

---

### Task 13: Verifikasi akhir, APK, dokumen teknis

**Files:**
- Modify: `docs/product/changes/2026-11-13-mvp-pengelola-parfum.md` (Bagian 9, Status `Selesai`), `docs/architecture/PROJECT_MAP.md`, `docs/architecture/data-model.md`, `docs/ops/deployment.md`, `AGENTS.md` (Perintah Penting)

- [ ] **Step 1:** `flutter analyze` → No issues; `flutter test` → semua PASS (lampirkan ringkasan).
- [ ] **Step 2:** `flutter build apk --release` (debug signing cukup untuk dibagikan ke teman) → catat ukuran `build/app/outputs/flutter-apk/app-release.apk`.
- [ ] **Step 3:** Ganti `applicationId` dari `com.example.parfum_application_1` **hanya bila pemohon setuju** (tanya); nama aplikasi di `AndroidManifest.xml` → minta nama dari pemohon.
- [ ] **Step 4:** Uji manual di HP pemohon semua butir Bagian 4 spec, termasuk mode pesawat dan ekspor → hapus data → impor. Catat yang lolos/gagal apa adanya.
- [ ] **Step 5:** Perbarui dokumen teknis (isi seperlunya, sesuai kode nyata): peta file, skema dua DB, perintah (`flutter analyze`, `flutter test`, `dart run build_runner build --delete-conflicting-outputs`, `dart run tool/build_catalog.dart <csv>`, `flutter build apk --release`). Isi Bagian 9 spec. Commit `docs: MVP results and technical docs`.
