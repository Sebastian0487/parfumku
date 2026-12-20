# PRD Perubahan: Katalog parfum dari dataset Fragrantica 2026 + daya tahan, sillage, musim

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-18-katalog-fragrantica-2026.md` |
| **Tipe** | `Lainnya` (data katalog + perubahan skema `catalog.db`) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-18 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (selesai 2026-12-18, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | sedang: 1 skema katalog, 1 pembangun katalog (tool), 1 repository + model, aset `catalog.db` dibangun ulang |

## 1. Ringkasan dan Alasan

- **Tujuan:** katalog bawaan diganti dari snapshot Fragrantica September 2024 (70.103 parfum, tanpa rilis 2025–2026) ke dataset Kaggle `ledecanteur/fragrantica-perfumes` (140.228 parfum, di-scrape 2026-09-19). Tiap parfum ikut menyimpan **daya tahan, sillage, dan musim** hasil suara komunitas.
- **Siapa terdampak:** pencarian katalog (tambah parfum, daftar Coba, ide), rekomendasi, dan ke depan layar yang menampilkan sifat parfum.
- **Akibat bila tidak dikerjakan:** parfum yang dibeli pengguna pada 2025–2026 (mis. French Avenue, Nusuk, Lattafa baru) tidak ketemu di pencarian.

## 2. Rincian

### E. Data katalog

- **Sumber baru:** `tool/data/raw/perfumes.csv` (139 MB, 140.228 baris; kolom diperiksa 2026-12-18). Format berbeda dari CSV lama: `accords` dan `notes_*` berbentuk `nama:bobot|nama:bobot`, ada `vote_count`, `year`, dan kolom agregat. `perfumes.jsonl` (isi sama) tidak dipakai. `fra_perfumes.csv` lama tidak lagi dimasukkan ke pembangun; CSV lokal (`Parfume Lokal Indonesian.csv`) tetap.
- **Kolom baru di `catalog_perfumes` (semua nullable, additive):**

| Kolom | Isi | Aturan |
|---|---|---|
| `longevity` | rata-rata daya tahan 1–5 (`longevity_avg`) | `null` bila total suara `longevity_b1..b5` < 5 |
| `sillage` | rata-rata sillage 1–4 (`sillage_avg`) | `null` bila total suara `sillage_b1..b4` < 5 |
| `season_winter`, `season_spring`, `season_summer`, `season_autumn` | porsi suara tiap musim, 0–1 (jumlah keempatnya = 1) | semua `null` bila total suara musim < 10 |

- **Parfum yang dimasukkan (disaring agar ukuran aset terkendali):** `vote_count` ≥ 10, **atau** rilis ≥ 2025, **atau** merek berkelompok `lokal` di `brand_groups.json`. Hitungan dari data: **86.008 parfum** (19.914 di antaranya rilis 2025–2026). Cakupan agregat di antara yang masuk: daya tahan 70.344, sillage 71.296, musim 71.444.
- **Pemetaan:** `name`, `brand`, `year`, `gender` (`male`/`female`/`unisex`), `rating_avg` → `ratingValue`, `vote_count` → `ratingCount`; 5 accord teratas dengan bobot urutan seperti sekarang (`rankedAccords`, bobot kekuatan Fragrantica tidak dipakai); notes dari `notes_top/middle/base` tanpa bobot.
- **Batasan data yang diketahui:** 38.637 baris hanya punya notes "datar" (tanpa atas/tengah/dasar), jadi notes-nya kosong (accord tetap ada). 2.791 baris tanpa accord. Tahun di luar 1700–2027 dianggap tidak diketahui. Dataset tidak memuat negara; kelompok merek tetap dari `brand_groups.json`.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** parser format baru di `tool/catalog`, kolom baru di skema katalog, regenerasi `catalog_database.g.dart`, kenaikan `kCatalogVersion` 3 → 4, ekspos kolom baru di `CatalogPerfume`, alias merek di `brand_groups.json` bila nama merek dataset baru tidak cocok, bangun ulang `assets/catalog/catalog.db`.
- **Di luar cakupan:** menampilkan daya tahan/sillage/musim di UI mana pun (PRD terpisah, lihat Bagian 8), memakai kolom lain (siang/malam, harga-sepadan, kemiripan, ringkasan AI), mengubah rekomendasi/popularitas, mengubah data pengguna (`app_database`), mengubah CSV lokal.
- **Tidak boleh berubah:** tabel dan data pengguna (koleksi, pemakaian, Coba), perilaku pencarian dan rekomendasi yang terlihat, parser format lama (`parseFragranticaRow`) dan test-nya, kolom yang sudah ada di `catalog_perfumes`.

## 4. Kriteria Penerimaan

- [ ] Mencari "Fakhar", "French Avenue", "Nusuk", dan "Hawas" menghasilkan parfum; sebelumnya French Avenue dan Nusuk tidak ada.
- [ ] Ada parfum rilis 2025 dan 2026 di katalog (`year` terisi).
- [ ] `CatalogPerfume` untuk parfum berdata memuat `longevity`, `sillage`, dan empat porsi musim; porsi musim berjumlah 1,0 (±0,001).
- [ ] Parfum dengan suara sedikit memiliki kolom itu `null` (bukan 0).
- [ ] Parfum lokal dari CSV lokal tetap ada dengan harga dan ukurannya.
- [ ] Aplikasi lama yang sudah terpasang membuka katalog baru tanpa error (berkas `catalog_v4.db` disalin, `catalog_v3.db` dihapus oleh `ensureCatalogFile`).
- [ ] Ukuran `catalog.db` tidak lebih dari 50 MB (sekarang 30 MB).
- [ ] Layar dan fitur lain tidak berubah.

## 5. Analisis Dampak

| Area | Dampak | Bukti |
|---|---|---|
| Aplikasi Flutter | `catalog_database.dart` (+kolom, versi 4), `catalog_repository.dart` (`_assemble`), `catalog_perfume.dart` (+field opsional); konsumen lain tidak berubah karena field baru opsional | `lib/core/catalog/*` dibaca 2026-12-18 |
| Data / skema | kolom baru nullable di katalog bawaan (bukan data pengguna), tidak mengubah yang ada | `catalog_database.dart` |
| Tool katalog | `csv_mapping.dart` (+kolom/sumber baru), `catalog_builder.dart` (`RawCatalogRow` +field, parser, `writeCatalog`), `build_catalog.dart` (filter) | `tool/catalog/*` |
| Kompatibilitas | aman: berkas katalog diberi nama per versi, versi lama dihapus otomatis | `catalog_loader.dart` |
| Privasi / lisensi | data hasil scraping Fragrantica; lisensi dataset belum dipastikan | Bagian 8 |

- **Risiko utama:** (1) memori saat membaca CSV 139 MB utuh lewat `readCsvRows` (daftar Map dari 140 ribu baris × 57 kolom); bila kehabisan memori, baris disaring sambil dibaca atau CSV dikecilkan ke kolom yang dipakai sebelum diproses. (2) Nama merek dataset baru bisa beda dari `brand_groups.json` (mis. "SAFF & Co." belum terdaftar sebagai lokal, "Sons Of Mykonos" belum terdaftar); kelompok merek bisa salah sampai alias ditambah. (3) Parfum lokal yang juga ada di Fragrantica: `dedupeByKey` mempertahankan baris Fragrantica, jadi harga CSV lokalnya hilang untuk pasangan itu (perilaku lama, diperiksa saat membangun).
- **Perubahan MERUSAK terdeteksi?** tidak. Skema bertambah nullable dan nama berkas katalog naik versi; yang perlu persetujuan eksplisit: perubahan skema katalog (Bagian 10).

## 6. Rencana

1. `csv_mapping.dart` + `detectFormat`: tambah sumber `fragranticaFull` (dikenali dari kolom `slug` dan `vote_count`) dan nama kolomnya; format lama tidak diubah.
2. `RawCatalogRow` + `BuiltPerfume`: tambah `year`, `longevity`, `sillage`, dan empat musim (opsional); `parseFragranticaFullRow` memetakan kolom dan menerapkan aturan `null` di Bagian 2; filter penyimpanan (suara ≥ 10 / rilis ≥ 2025 / merek lokal) di `build_catalog.dart`.
3. `catalog_database.dart`: kolom baru + `year` (kolom ini sudah ada tapi belum pernah terisi); `kCatalogVersion` = 4; jalankan `dart run build_runner build --delete-conflicting-outputs`.
4. `catalog_repository.dart` dan `catalog_perfume.dart`: baca dan ekspos kolom baru sebagai field opsional.
5. `brand_groups.json`: tambah alias yang terbukti tidak cocok (daftar dari keluaran pembangun, bukan tebakan).
6. Bangun katalog: `dart run tool/build_catalog.dart "tool/data/raw/perfumes.csv" "tool/data/raw/Parfume Lokal Indonesian.csv"`; laporkan jumlah baris, ukuran, jumlah per kelompok merek, dan hitungan kriteria Bagian 4.
7. Perbarui dokumen teknis satu baris (data-model bila ada; bila tidak, catatan di PRD ini).

- **File baru:** tidak ada (kecuali bila pembaca CSV perlu dipisah; dilaporkan bila terjadi).
- **File lama yang disentuh:** `tool/catalog/csv_mapping.dart`, `tool/catalog/catalog_builder.dart`, `tool/build_catalog.dart`, `tool/data/brand_groups.json`, `lib/core/catalog/catalog_database.dart` (+ `.g.dart` hasil generate), `catalog_repository.dart`, `catalog_perfume.dart`, `assets/catalog/catalog.db`.
- **Perintah:** `dart run build_runner build --delete-conflicting-outputs`, `dart run tool/build_catalog.dart ...`, `flutter analyze` sekali di akhir.
- **Hal yang perlu persetujuan (AGENT_CONTEXT Bagian 9):** perubahan skema katalog dan penggantian aset `catalog.db` (30 MB → perkiraan 38–45 MB).

## 7. Pengujian dan Verifikasi

- **Test otomatis ditambah:** tidak (sesuai aturan pemohon: test tidak ditulis kecuali diminta).
- **Test lama yang mungkin perlu disesuaikan:** `test/tool/catalog_builder_test.dart` (`RawCatalogRow`, `detectFormat`), `test/core/catalog/catalog_repository_test.dart` dan `test/helpers/test_app.dart` (`writeCatalog`, `CatalogPerfumes`). Perubahan dibuat kompatibel (field opsional) agar tetap hijau; tidak dijalankan oleh agent.
- **Verifikasi agent:** `flutter analyze` bersih; laporan pembangun katalog (jumlah baris, ukuran, hitungan kriteria 1–5 dari `catalog.db` lewat kueri SQLite).
- **Uji manual pemohon:** 1. jalankan aplikasi dan buka Tambah parfum; 2. cari "Fakhar", "French Avenue", "Nusuk", "Hawas", "Khamrah"; 3. cari satu parfum 2025 yang Anda tahu; 4. cari parfum lokal (HMNS, Mykonos, Carl & Claire); 5. cek Koleksi, Coba, dan ide tetap berfungsi seperti biasa.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| Daya tahan, sillage, dan musim hanya disimpan di katalog (belum tampil). Mau ditampilkan juga? Usulan: PRD terpisah sesudah ini (mis. di detail pilihan katalog dan layar Coba). | Tidak dijawab; dipakai usulan agent: belum tampil, PRD terpisah | 2026-12-18 |
| Lisensi dataset belum dipastikan (hasil scraping Fragrantica). Aman untuk pemakaian pribadi; sebelum rilis publik perlu dicek. Lanjut dengan catatan ini? | Tidak dijawab; lanjut dengan catatan (disetujui secara umum) | 2026-12-18 |
| Ambang penyaringan (suara ≥ 10, rilis ≥ 2025, merek lokal → ±86 ribu parfum, perkiraan 38–45 MB) cukup, atau mau lebih besar (suara ≥ 1 → ±121 ribu) atau lebih kecil? | Tidak dijawab; dipakai usulan agent (suara ≥ 10) | 2026-12-18 |
| Agent boleh menjalankan `build_runner` dan pembangun katalog sendiri (menghasilkan kode dan `catalog.db`, bukan build/test/run aplikasi), atau Anda yang menjalankan? | Agent yang menjalankan | 2026-12-18 |

## 9. Hasil

- **Ringkasan:** katalog dibangun ulang dari `perfumes.csv` + CSV lokal: **86.065 parfum**, `catalog.db` **40,4 MB**, versi katalog 4. Kolom baru terisi: daya tahan 69.579, sillage 70.518, musim 70.673 (porsi musim berjumlah 1,0 di semua baris; rata-rata di bawah skala, mis. 0, dijadikan `null`). Rilis 2025 ke atas: 19.735 (2026: 6.964). Per kelompok: designer 77.905, niche 3.029, timurTengah 3.995, lokal 1.136.
- **Dibuat:** tidak ada · **Diubah:** `tool/catalog/csv_mapping.dart` (sumber, kolom, ambang suara), `tool/catalog/catalog_builder.dart` (`RawCatalogRow`/`BuiltPerfume` +field, `parseFragranticaFullRow`, `detectFormat`, `mergeCurated`, `withoutUnusedNotes`, `writeCatalog`), `tool/build_catalog.dart` (sumber baru + penyaringan), `lib/core/domain/scent.dart` (`Seasons`), `lib/core/catalog/catalog_database.dart` (+kolom, versi 4) dan `.g.dart` (hasil generate), `catalog_perfume.dart` dan `catalog_repository.dart` (field baru), `assets/catalog/catalog.db`.
- **Perintah yang dijalankan agent:** `dart run build_runner build`, `dart run tool/build_catalog.dart "tool/data/raw/perfumes.csv" "tool/data/raw/Parfume Lokal Indonesian.csv"` (36 detik, tanpa kehabisan memori), `flutter analyze`.
- **Diverifikasi:** `flutter analyze` bersih; kueri SQLite pada `catalog.db`: Fakhar (16), French Avenue (158), Nusuk (29), Hawas (38), Khamrah (5) ada dan berkelompok `timurTengah`; Asad Elixir dan Liquid Brun Limited Edition 2025 ada; harga lokal terisi untuk 924 baris (mis. HMNS); versi meta = 4; ukuran < 50 MB.
- **Belum diverifikasi:** aplikasi belum dijalankan; test belum dijalankan (aturan pemohon); penyalinan `catalog_v4.db` di perangkat.
- **Dokumen teknis diperbarui:** tidak; `docs/architecture/data-model.md` tidak memuat bagian katalog.
- **Tindak lanjut / utang teknis:** (1) merek Timur Tengah yang masih terbaca `designer` karena belum ada di `brand_groups.json`: Alkemia Perfumes, ALREHAB PERFUMES, Ensar Oud, Arabiyat Prestige, Mawwal Arabia, Al-Jazeera Perfumes, Al Absar, Azha Perfumes; tidak saya tambahkan karena asal negaranya belum dipastikan. (2) 38.637 parfum dataset hanya punya notes datar, jadi notes-nya kosong. (3) Tampilkan daya tahan/sillage/musim di UI (PRD terpisah). (4) Cek lisensi dataset sebelum rilis publik.

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-12-18
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** perubahan skema katalog dan penggantian `assets/catalog/catalog.db`.
