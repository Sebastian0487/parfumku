# Tahap 2 — "Ide untuk dicoba" + "Mau dicoba" Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ganti tab Rekomendasi dengan tab "Coba": ide parfum yang jujur sebagai kandidat untuk dicium, plus daftar "Mau dicoba" untuk mencatat hasil mencium di toko, yang ikut mempengaruhi ide berikutnya.

**Architecture:** Katalog mendapat penanda `accordsInferred`. DB pengguna v3 mendapat tabel `try_items` yang merujuk ke katalog lewat `catalogId`. Mesin rekomendasi diperluas dengan pengecualian dan bobot umpan balik (fungsi murni). UI baru ada di `features/try_list/`.

**Tech Stack:** sama dengan sebelumnya; tanpa paket baru.

**Spec:** `docs/product/changes/2026-11-14-ide-dan-mau-dicoba.md` (Status: Disetujui).

## Global Constraints

- Tab bawah ketiga: label **"Coba"**, path `/coba`; sub-tab **"Ide untuk dicoba"** · **"Mau dicoba (n)"**.
- Penilaian: `like` 👍 Suka · `meh` 😐 Biasa · `dislike` 👎 Tidak suka; `null` = Belum dicoba.
- Umpan balik pada skor ide: **+0,10 × cosine(accords kandidat, profil 👍)** dan **−0,30 × cosine(accords kandidat, profil 👎)**; semua `catalogId` di daftar dikecualikan dari ide.
- Teks alasan "Ide": `"Kamu sering pakai aroma <a> & <b> — layak dicium"` (1 accord → `"aroma <a>"`; tak ada yang sama → `"Cocok dengan profil aromamu — layak dicium"`). "Coba yang baru": `"Keluar dari kebiasaan: aroma <accord>"`.
- Label: `"aroma diperkirakan dari notes"` untuk `accordsInferred == true`.
- DB pengguna **v3**; cadangan v1/v2 tetap bisa diimpor. Katalog `kCatalogVersion = 3`.
- Commit diakhiri `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **`catalogId` di daftar tidak ada lagi di katalog** (katalog dibangun ulang) → item tampil "Parfum tidak ditemukan di katalog", bisa dihapus, aplikasi tidak crash. Test di Task 4.
2. **Menambah parfum yang sama dua kali ke daftar** → tetap satu item (unik). Test di Task 2.
3. **Profil 👍/👎 kosong** → skor sama persis dengan versi tanpa umpan balik. Test di Task 3.
4. **Update dari DB v2 berisi data** → data utuh, tabel baru ada. Test di Task 2.
5. **"Sudah beli" dibatalkan di tengah form** → item tidak tertanda dibeli. Test di Task 4.

---

### Task 1: Katalog — `accordsInferred` + `getByIds`

**Files:**
- Modify: `tool/catalog/catalog_builder.dart` (`BuiltPerfume.accordsInferred`, `buildFromRow(..., accordsInferred)`, `mergeCurated` → false untuk kurasi, `withoutUnusedNotes` menyalin field, `writeCatalog`), `tool/build_catalog.dart` (lokal → `accordsInferred: true`), `lib/core/catalog/catalog_database.dart` (kolom `accordsInferred` bool default false, `kCatalogVersion = 3`), `lib/core/catalog/catalog_perfume.dart` (field `final bool accordsInferred`, default false), `lib/core/catalog/catalog_repository.dart` (mapping + `getByIds`), `assets/catalog/catalog.db` (bangun ulang)
- Test: `test/tool/catalog_builder_test.dart`, `test/core/catalog/catalog_repository_test.dart`

**Interfaces:**
- Produces: `CatalogPerfume.accordsInferred`; `Future<Map<int, CatalogPerfume>> CatalogRepository.getByIds(Iterable<int> ids)` (id tak dikenal diabaikan; kosong → `{}`).

- [ ] **Step 1: Test gagal:** builder — `mergeCurated` pada entri lokal ber-`accordsInferred: true` menghasilkan `false` (kurasi menimpa accords); `withoutUnusedNotes` mempertahankan `accordsInferred`. Repository — item ditulis dengan `accordsInferred: true` dibaca kembali `true`; `getByIds([idA, 99999])` → hanya `idA`; `getByIds([])` → `{}`.
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementasi; `dart run build_runner build --delete-conflicting-outputs`. **Step 4:** Test → PASS.
- [ ] **Step 5:** Bangun ulang katalog: `dart run tool/build_catalog.dart "tool/data/raw/fra_perfumes.csv" "tool/data/raw/Parfume Lokal Indonesian.csv"`; pastikan < 30 MB. Commit `feat: mark inferred accords in catalog`.

---

### Task 2: DB v3 — `try_items`, repository, cadangan v3

**Files:**
- Create: `lib/features/try_list/domain/try_item.dart`, `lib/features/try_list/data/try_repository.dart`
- Modify: `lib/core/db/app_database.dart` (tabel, `schemaVersion` 3, `onUpgrade` `from < 3`), `lib/core/db/db_providers.dart`, `lib/features/backup/data/backup_service.dart` (tabel + `kTablesAddedInV3 = {'try_items'}`: boleh absen bila versi cadangan < 3; ganti logika v2 menjadi peta "tabel → versi diperkenalkan")
- Test: `test/features/try_list/try_repository_test.dart`, `test/core/db/migration_test.dart` (kasus v2→v3), `test/features/backup/backup_service_test.dart`

**Interfaces:**
- Produces:
  - `enum TryVerdict { like('Suka', '👍'), meh('Biasa', '😐'), dislike('Tidak suka', '👎'); final String label; final String emoji; }`
  - `class TryItem { int id; int catalogId; DateTime addedAt; TryVerdict? verdict; String? note; DateTime? triedAt; DateTime? boughtAt; }`
  - Tabel drift `TryItems` (`@DataClassName('TryItemRow')`), `catalogId` unik.
  - `TryRepository(AppDatabase)`: `Stream<List<TryItem>> watchAll()` (terbaru dulu), `Future<void> add(int catalogId)` (sudah ada → tidak berubah), `Future<void> setVerdict(int id, TryVerdict? verdict, {String? note})` (verdict null → `triedAt` null; selain itu `triedAt` = sekarang bila sebelumnya null), `Future<void> markBought(int id)`, `Future<void> remove(int id)`.
  - `tryRepositoryProvider`.

- [ ] **Step 1: Test gagal:** `add(5)` dua kali → satu item; `setVerdict(id, like, note: 'lembut')` → verdict, note, `triedAt != null`; `setVerdict(id, null)` → `triedAt == null`; `markBought` → `boughtAt != null`; `remove`; migrasi: DB dibuat, `DROP TABLE try_items`, `user_version = 2`, buka ulang → data utuh + `add` berhasil; cadangan: round-trip menjaga item; cadangan v2 tanpa `try_items` diterima; cadangan v3 tanpa `try_items` ditolak; cadangan v1 (tanpa `perfume_occasions` dan `try_items`) diterima.
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementasi + build_runner. **Step 4:** Seluruh suite hijau. Commit `feat: try list table (db v3) with backup support`.

---

### Task 3: Mesin ide — pengecualian, umpan balik, teks baru

**Files:**
- Modify: `lib/features/recommendation/domain/recommender.dart`, `test/features/recommendation/recommender_test.dart` (teks alasan lama diganti sesuai spec)

**Interfaces:**
- Consumes: `CatalogPerfume`, `ScentProfile`.
- Produces: parameter baru opsional di `recommendSimilar` dan `recommendNew`: `Set<int> excludedCatalogIds = const {}`, `List<CatalogPerfume> liked = const []`, `List<CatalogPerfume> disliked = const []`. Konstanta `kLikedBonus = 0.10`, `kDislikedPenalty = 0.30`. `Map<String, double> feedbackProfile(List<CatalogPerfume>)` (jumlah bobot accords, dinormalisasi; kosong → `{}`).

- [ ] **Step 1: Test gagal:**
  - kandidat ber-`id` di `excludedCatalogIds` tidak muncul (similar & new);
  - dua kandidat sama skor, salah satunya mirip parfum `disliked` → yang mirip turun ke bawah; mirip `liked` → naik ke atas;
  - `liked`/`disliked` kosong → skor identik dengan pemanggilan tanpa parameter;
  - alasan similar: profil {citrus, aromatic}, kandidat {citrus, aromatic} → `"Kamu sering pakai aroma citrus & aromatic — layak dicium"`; kandidat {oud} → `"Cocok dengan profil aromamu — layak dicium"`;
  - alasan new: `"Keluar dari kebiasaan: aroma woody"`.
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementasi: skor similar += `kLikedBonus × cosine(likedProfile, c)` − `kDislikedPenalty × cosine(dislikedProfile, c)`; skor new idem. Accords alasan = accords kandidat yang ada di profil, urut bobot profil turun, maks 2. **Step 4:** Test → PASS. Commit `feat: idea engine learns from try verdicts`.

---

### Task 4: UI tab "Coba"

**Files:**
- Create: `lib/features/try_list/ui/try_providers.dart`, `try_screen.dart` (Scaffold + 2 sub-tab), `ideas_tab.dart` (pengganti isi `recommendation_screen.dart`), `try_list_tab.dart`, `verdict_sheet.dart`, `catalog_picker_sheet.dart`
- Modify: `lib/app/router.dart` (`/rekomendasi` → `/coba`, `TryScreen`), `lib/app/shell.dart` (label "Coba", ikon `Icons.science_outlined`), `lib/features/recommendation/ui/recommendation_providers.dart` (`recommendationsProvider` memakai daftar coba: exclusions + liked/disliked via `getByIds`), `lib/features/collection/ui/add_perfume_screen.dart` (param baru `CatalogPerfume? initial` → langsung terpilih; `onSaved` dipanggil hanya setelah simpan berhasil)
- Delete: `lib/features/recommendation/ui/recommendation_screen.dart` (diganti `ideas_tab.dart`)
- Test: `test/features/try_list/try_screen_test.dart`, `test/app/shell_test.dart` (label tab)

**Interfaces:**
- Consumes: `TryRepository` (Task 2), `getByIds`, `accordsInferred` (Task 1), parameter recommender (Task 3), `AddPerfumeScreen`.
- Produces: `tryItemsProvider` (`StreamProvider<List<TryItem>>`), `tryEntriesProvider` (`FutureProvider<List<TryEntry>>`, `TryEntry { TryItem item; CatalogPerfume? perfume; }`), `TryScreen`.

- [ ] **Step 1: Test gagal** (DB in-memory, katalog berisi 2 parfum populer):
  - Ide menampilkan kandidat A; tap **"+ Mau dicoba"** → A hilang dari Ide, sub-tab berbunyi `"Mau dicoba (1)"`, A ada di daftar sebagai "Belum dicoba";
  - parfum lokal `accordsInferred` menampilkan `"aroma diperkirakan dari notes"`;
  - tandai A → sheet penilaian → `Suka` + catatan `"lembut"` → item menampilkan 👍 dan `lembut`; filter `Disukai` hanya menampilkan A; filter `Belum dicoba` kosong;
  - item dengan `catalogId` tak dikenal tampil `"Parfum tidak ditemukan di katalog"` dan bisa dihapus;
  - shell: label tab ketiga `Coba`.
- [ ] **Step 2:** Run → FAIL. **Step 3:** Implementasi. "Sudah beli" (hanya item 👍): `Navigator.push(AddPerfumeScreen(initial: perfume, onSaved: …markBought…))`; kembali tanpa simpan → tidak ada perubahan. Pencarian katalog di sheet memakai `catalogSearchProvider`.
- [ ] **Step 4:** `flutter analyze` bersih; seluruh suite hijau. Commit `feat: try tab with ideas and try list`.

---

### Task 5: Penutup

- [ ] **Step 1:** `flutter test` → hijau; `flutter build apk --release` sukses.
- [ ] **Step 2:** Isi Bagian 9 PRD, Status `Dikerjakan` (menunggu uji manual). Commit `docs: tahap 2 results`.
