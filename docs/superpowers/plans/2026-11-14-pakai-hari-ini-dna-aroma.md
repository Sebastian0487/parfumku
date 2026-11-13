# Tahap 1 — "Pakai apa hari ini?" + "DNA Aroma" Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Saran parfum harian dari koleksi sendiri berdasarkan suasana, dan kartu "DNA Aroma" visual yang bisa dibagikan.

**Architecture:** Satu tabel baru `perfume_occasions` (skema DB v2) menyimpan suasana pilihan pengguna; tanpa pilihan, suasana ditebak dari 2 accord teratas. Logika murni di `features/today/domain/` dan `features/insights/domain/scent_dna.dart`; UI tipis membaca provider. Roda aroma digambar `CustomPainter`, dibagikan via `RepaintBoundary` → PNG → `share_plus`.

**Tech Stack:** sama dengan MVP (Flutter 3.44, Riverpod 3, drift, share_plus, path_provider). Tanpa paket baru.

**Spec:** `docs/product/changes/2026-11-14-pakai-hari-ini-dna-aroma.md` (Status: Disetujui).

## Global Constraints

- Offline penuh; tanpa paket baru; UI bahasa Indonesia; warna/jarak hanya dari `AppTokens`.
- Suasana: **Kerja · Santai · Kencan · Malam**, plus filter **Bebas** (semua).
- Peta accord→suasana (2 accord teratas; tanpa accord yang terpetakan → semua suasana):
  - citrus, fresh, aquatic, green, aromatic, fresh spicy, lavender → Kerja, Santai
  - sweet, vanilla, amber, warm spicy, oud, leather, tobacco → Kencan, Malam
  - floral, white floral, rose, powdery, musky → Kerja, Kencan
  - fruity → Santai, Kencan
  - woody, earthy → semua
- Skor saran = `min(hariTidakDipakai, 60) × 1 + sisa% × 0,3`; maks **3** saran; parfum yang disemprot **hari ini (tanggal kalender lokal)** dikecualikan.
- Keluarga aroma: Segar (citrus, fresh, aquatic, green, aromatic, fresh spicy, lavender) · Manis (sweet, vanilla, caramel, fruity, gourmand) · Bunga (floral, white floral, rose, powdery) · Kayu (woody, earthy, oud, leather, tobacco) · Hangat (warm spicy, amber, musky).
- Pola waktu: ≥ 60% semprotan (30 hari) pukul 17.00–04.59 → "malam hari"; ≥ 60% pukul 05.00–16.59 → "siang hari"; selain itu → "kapan saja".
- Roda DNA: maks **6** irisan + "lainnya".
- Skema DB pengguna **v2**; cadangan v1 tetap bisa diimpor.
- Commit diakhiri `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **Parfum tanpa accord / accord tak terpetakan** → cocok untuk semua suasana, bukan hilang dari saran. Test di Task 2.
2. **"Hari ini" = tanggal kalender lokal**: dipakai kemarin 23.59 tetap disarankan pukul 00.01. Test di Task 2.
3. **Dua botol dari parfum yang sama** → parfum itu muncul sekali saja di saran. Test di Task 2.
4. **Update dari DB v1 yang sudah berisi data** → data utuh, tabel baru ada. Test di Task 1.
5. **Belum ada pemakaian sama sekali** → DNA tetap tampil dengan "kapan saja", tanpa bagi-nol. Test di Task 3.

---

### Task 1: DB v2 — tabel suasana, repository, cadangan v2

**Files:**
- Modify: `lib/core/db/app_database.dart` (tabel + `schemaVersion` 2 + `onUpgrade`), `lib/core/db/db_providers.dart` (provider), `lib/features/backup/data/backup_service.dart` (tabel baru, toleransi v1)
- Create: `lib/features/today/domain/occasion.dart` (enum saja di task ini), `lib/features/today/data/occasion_repository.dart`
- Test: `test/core/db/migration_test.dart`, `test/features/today/occasion_repository_test.dart`, tambah kasus di `test/features/backup/backup_service_test.dart`

**Interfaces:**
- Produces:
  - `enum Occasion { kerja('Kerja'), santai('Santai'), kencan('Kencan'), malam('Malam'); final String label; static Occasion fromName(String) }`
  - Tabel drift `PerfumeOccasions` (`@DataClassName('PerfumeOccasionRow')`): `perfumeId` (FK `Perfumes`, cascade), `occasion` text; primary key `{perfumeId, occasion}`.
  - `OccasionRepository(AppDatabase db)`: `Stream<Map<int, Set<Occasion>>> watchAll()` (kunci = perfumeId; hanya parfum yang punya pilihan), `Future<void> setOccasions(int perfumeId, Set<Occasion> occasions)` (set kosong = kembali otomatis).
  - `final occasionRepositoryProvider = Provider<OccasionRepository>`.
  - Backup: tabel `'perfume_occasions'` ditambah setelah `perfumes`; konstanta `const kTablesAddedInV2 = {'perfume_occasions'}` — boleh absen bila `schemaVersion` cadangan < 2.

- [ ] **Step 1: Test gagal**
  - `migration_test.dart`: buka `AppDatabase` di file temp, tambah 1 parfum + 1 botol, lalu `DROP TABLE perfume_occasions` dan `PRAGMA user_version = 1`, tutup. Buka ulang → `expect(snapshots, hasLength(1))` dan `OccasionRepository.setOccasions` + `watchAll()` berhasil.
  - `occasion_repository_test.dart`: `setOccasions(p, {kencan, malam})` → `watchAll().first[p] == {kencan, malam}`; `setOccasions(p, {})` → kunci `p` hilang; hapus parfum → baris ikut terhapus.
  - backup: ekspor → ubah `schemaVersion` ke 1 dan hapus `tables.perfume_occasions` → `importJson` **berhasil**; cadangan v2 tanpa `perfume_occasions` → `BackupFormatException`; round-trip v2 mempertahankan suasana.
- [ ] **Step 2:** `flutter test test/core/db test/features/today test/features/backup` → FAIL.
- [ ] **Step 3:** Implementasi. `onUpgrade: (m, from, to) async { if (from < 2) await m.createTable(perfumeOccasions); }`. `dart run build_runner build --delete-conflicting-outputs`.
- [ ] **Step 4:** Test → PASS; `flutter test` seluruhnya hijau.
- [ ] **Step 5:** Commit `feat: perfume occasions table (db v2) with backup support`.

---

### Task 2: Logika "Pakai apa hari ini?"

**Files:**
- Modify: `lib/features/today/domain/occasion.dart` (peta + `inferOccasions`)
- Create: `lib/features/today/domain/today_picker.dart`
- Test: `test/features/today/occasion_test.dart`, `test/features/today/today_picker_test.dart`

**Interfaces:**
- Consumes: `Occasion` (Task 1), `BottleSnapshot` (`collection_models.dart`), `AccordWeight`.
- Produces:
  - `Set<Occasion> inferOccasions(List<AccordWeight> accords)`
  - `Set<Occasion> effectiveOccasions(BottleSnapshot b, Map<int, Set<Occasion>> userChoices)` — pilihan pengguna menang.
  - `class TodayPick { final BottleSnapshot bottle; final String reason; }`
  - `class TodayResult { final List<TodayPick> picks; final bool allUsedToday; final bool fallback; }`
  - `TodayResult pickForToday({required List<BottleSnapshot> bottles, required Map<int, Set<Occasion>> userChoices, required Occasion? occasion, required DateTime now, int limit = 3})` — `occasion == null` = Bebas.
  - Alasan (urutan prioritas): hari tak dipakai ≥ 14 → `"Belum dipakai N minggu"` (N = hari ~/ 7); sisa ≥ 80% → `"Masih X% — ayo dipakai"`; selain itu → `"Cocok untuk <label huruf kecil>"` (Bebas: `"Siap dipakai hari ini"`). Fallback → alasan `"Tidak ada yang pas untuk suasana ini — coba yang lama tak dipakai"`.

- [ ] **Step 1: Test gagal**

```dart
// occasion_test.dart
expect(inferOccasions(rankedAccords(['citrus', 'fresh'])), {Occasion.kerja, Occasion.santai});
expect(inferOccasions(rankedAccords(['vanilla', 'floral'])), {Occasion.kencan, Occasion.malam, Occasion.kerja});
expect(inferOccasions(rankedAccords(['woody'])), Occasion.values.toSet());
expect(inferOccasions(const []), Occasion.values.toSet());
expect(inferOccasions(rankedAccords(['metallic'])), Occasion.values.toSet());
// pilihan pengguna menang
expect(effectiveOccasions(snap(perfumeId: 9, accords: ['citrus']), {9: {Occasion.malam}}), {Occasion.malam});
```
  `today_picker_test.dart` (now = 2026-11-14 00:01): "Kencan" memilih vanilla dan bukan citrus; parfum dipakai 2026-11-14 00:00 dikecualikan, yang dipakai 2026-11-13 23:59 tidak; dua botol `perfumeId` sama → satu saran; maks 3; urutan skor (60 hari idle mengalahkan 10 hari idle); alasan `"Belum dipakai 3 minggu"` untuk idle 21 hari; `"Masih 92% — ayo dipakai"` untuk idle 2 hari sisa 92%; semua dipakai hari ini → `allUsedToday == true`, `picks` kosong; tidak ada yang cocok suasana → `fallback == true` dengan parfum paling lama idle; botol `sold`/`empty` tidak pernah disarankan.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi.
- [ ] **Step 4:** Test → PASS. Commit `feat: today picker and occasion inference`.

---

### Task 3: Logika "DNA Aroma"

**Files:**
- Create: `lib/features/insights/domain/scent_dna.dart`
- Test: `test/features/insights/scent_dna_test.dart`

**Interfaces:**
- Consumes: `ScentProfile` (`recommendation/domain/scent_profile.dart`), `UsageEntryWithBottle`.
- Produces:
  - `enum ScentFamily { segar('segar'), manis('manis'), bunga('bunga'), kayu('kayu'), hangat('hangat'); final String label; }`, `ScentFamily? familyOf(String accord)`
  - `typedef DnaSlice = ({String accord, double share, ScentFamily? family});`
  - `List<DnaSlice> dnaSlices(Map<String, double> accords, {int max = 6})` — urut turun; sisa digabung ke irisan `accord: 'lainnya'` (family null) bila > 0.
  - `Map<ScentFamily, double> familyShares(Map<String, double> accords)` — dinormalisasi ke 1 (accord tanpa keluarga diabaikan).
  - `enum WearTime { siang, malam, kapanSaja }`, `WearTime wearTime(List<UsageEntryWithBottle> usage)` — dibobot jumlah semprot.
  - `String dnaSentence(Map<ScentFamily, double> families, WearTime time)`.
  - `typedef ScentDna = ({List<DnaSlice> slices, String sentence});`, `ScentDna? buildScentDna(ScentProfile profile, List<UsageEntryWithBottle> usage)` — `null` bila profil kosong.

- [ ] **Step 1: Test gagal**

```dart
expect(familyOf('vanilla'), ScentFamily.manis);
expect(familyOf('metallic'), isNull);
final slices = dnaSlices({for (var i = 0; i < 8; i++) 'a$i': 1 / 8});
expect(slices, hasLength(7));
expect(slices.last.accord, 'lainnya');
expect(slices.last.share, closeTo(2 / 8, 1e-9));
expect(wearTime(spraysAt([20, 21, 22, 10])), WearTime.malam);   // 3 dari 4 malam = 75%
expect(wearTime(spraysAt([10, 11, 20])), WearTime.siang);       // 67%
expect(wearTime(spraysAt([10, 20])), WearTime.kapanSaja);
expect(wearTime(const []), WearTime.kapanSaja);
expect(wearTime(spraysAt([4])), WearTime.malam);                // 04.59 masih malam
expect(
  dnaSentence({ScentFamily.hangat: 0.5, ScentFamily.manis: 0.3, ScentFamily.segar: 0.2}, WearTime.malam),
  'Kamu pencinta aroma hangat & manis, paling sering memakai parfum di malam hari.',
);
expect(dnaSentence({ScentFamily.segar: 1}, WearTime.kapanSaja),
    'Kamu pencinta aroma segar, memakai parfum kapan saja.');
expect(buildScentDna(const ScentProfile(accords: {}, notes: {}), const []), isNull);
```
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Tambah warna keluarga ke `AppTokens` (`familySegar`, `familyManis`, `familyBunga`, `familyKayu`, `familyHangat`, `familyLainnya`).
- [ ] **Step 4:** Test → PASS. Commit `feat: scent DNA logic`.

---

### Task 4: UI "Pakai apa hari ini?" + editor suasana

**Files:**
- Create: `lib/features/today/ui/today_providers.dart`, `lib/features/today/ui/today_card.dart`, `lib/features/today/ui/occasion_editor.dart`
- Modify: `lib/features/home/ui/home_screen.dart` (kartu di atas "Semprot cepat"), `lib/features/collection/ui/perfume_detail_screen.dart` (editor di atas section "Botol")
- Test: `test/features/today/today_card_test.dart`, `test/features/today/occasion_editor_test.dart`

**Interfaces:**
- Consumes: `pickForToday`, `effectiveOccasions` (Task 2), `OccasionRepository` (Task 1), `showSprayCounterSheet`, `bottleSnapshotsProvider`.
- Produces: `userOccasionsProvider` (`StreamProvider<Map<int, Set<Occasion>>>`), `todayProvider` (`Provider.family<TodayResult, Occasion?>`), `TodayCard()`, `OccasionEditor(bottle: BottleSnapshot)`.

- [ ] **Step 1: Test gagal** (DB in-memory via `test/helpers/test_app.dart`, pola `finish()`):
  - `today_card_test`: koleksi Citrus (accord citrus) + Vanila (accord vanilla) → tap chip `Kencan` → `find.text('Vanila')` ada, `find.text('Citrus')` tidak; tap chip `Bebas` → keduanya ada.
  - `occasion_editor_test`: parfum citrus menampilkan chip Kerja & Santai terpilih + label `otomatis`; tap `Malam` → `watchAll()` berisi suasana baru dan label `otomatis` hilang; tap `Kembalikan otomatis` → pilihan dihapus.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. Chip suasana: `ChoiceChip` (Bebas default terpilih). Tiap saran: nama, merek, alasan, tombol Semprot. Pesan `allUsedToday`: `"Semua parfum sudah dipakai hari ini 🎉"`.
- [ ] **Step 4:** Test → PASS; seluruh suite hijau. Commit `feat: today card and occasion editor`.

---

### Task 5: UI "DNA Aroma" + bagikan + penutup

**Files:**
- Create: `lib/features/insights/ui/dna_wheel.dart` (CustomPainter donat), `lib/features/insights/ui/dna_card.dart`, `lib/core/widgets/share_image.dart`
- Modify: `lib/features/insights/ui/scent_profile_screen.dart` (judul "DNA Aroma", kartu DNA + tombol Bagikan + kartu keseimbangan), `lib/features/insights/ui/insights_providers.dart` (`scentDnaProvider`), `lib/features/home/ui/home_screen.dart` (kartu ringkas → `/profil-aroma`, menggantikan tombol "Lihat profil aroma"), `docs/product/changes/2026-11-14-pakai-hari-ini-dna-aroma.md` (Bagian 9, Status)
- Test: `test/features/insights/dna_card_test.dart`

**Interfaces:**
- Consumes: `buildScentDna` (Task 3), `buildScentProfile`, `recentUsageProvider`, `bottleSnapshotsProvider`.
- Produces: `scentDnaProvider` (`Provider<ScentDna?>`), `DnaCard({required ScentDna dna, bool compact = false})`, `Future<void> shareWidgetImage(GlobalKey boundaryKey, {required String fileName, String? text})`.

- [ ] **Step 1: Test gagal:** `DnaCard` dengan DNA contoh menampilkan kalimat dan legenda accord (`find.text('vanilla · 40%')`); `compact: true` tidak menampilkan legenda.
- [ ] **Step 2:** Run → FAIL.
- [ ] **Step 3:** Implementasi. `shareWidgetImage`: `RenderRepaintBoundary.toImage(pixelRatio: 3)` → PNG → file temp `dna-aroma.png` → `SharePlus.instance.share(ShareParams(files: [XFile(path)], text: text))`. DNA kosong → `EmptyState("Tambah parfum untuk melihat DNA Aroma-mu")`.
- [ ] **Step 4:** `flutter analyze` bersih; `flutter test` seluruhnya hijau; `flutter build apk --release` sukses.
- [ ] **Step 5:** Isi Bagian 9 PRD, Status `Dikerjakan` (menunggu uji manual). Commit `feat: scent DNA screen with sharing`.
