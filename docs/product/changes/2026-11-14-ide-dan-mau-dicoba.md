# PRD Perubahan: Tahap 2 — "Ide untuk dicoba" + daftar "Mau dicoba"

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-11-14-ide-dan-mau-dicoba.md` |
| **Tipe** | `Fitur baru` (mengganti tab Rekomendasi) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-11-14 · **Prioritas:** tinggi |
| **Status** | `Dikerjakan` (kode selesai; menunggu uji manual di HP) |
| **Ukuran (diisi agent)** | sedang: 1 tabel pengguna baru, 1 kolom katalog baru, tab Rekomendasi dirombak |

## 1. Ringkasan dan Alasan

- **Masalah:** rekomendasi "parfum ini mirip" tidak akurat karena notes yang sama ≠ wangi yang sama; akurasi hanya didapat dengan **mencium langsung**. Scraping dilarang.
- **Tujuan:** ubah rekomendasi menjadi **kandidat untuk dicium**, dan bantu pengguna mencatat hasil mencium di toko. Aplikasi **belajar dari penilaian pengguna**, jadi akurasinya datang dari hidung pengguna sendiri.
- **Bagian dari rencana 4 tahap** (tahap 2 dari 4). Tahap 3 (Rekap) dan 4 (widget) di luar PRD ini.

## 2. Rincian Fitur Baru

### Tab "Coba" (mengganti tab "Rekomendasi")
Dua sub-tab: **Ide untuk dicoba** · **Mau dicoba (n)**.

### F7. Ide untuk dicoba
- Isi = mesin rekomendasi yang sudah ada (profil aroma + prioritas lokal/Timur Tengah), dengan **bingkai baru**: judul kartu tetap nama parfum, tetapi alasan ditulis sebagai ajakan mencoba, mis. *"Kamu sering pakai aroma vanilla & amber — layak dicium"*; bagian "Coba yang baru" menjadi *"Keluar dari kebiasaan: aroma woody"*.
- **Label kejujuran:** parfum yang accord-nya **ditebak dari notes** (kebanyakan parfum lokal) diberi keterangan kecil *"aroma diperkirakan dari notes"*.
- Tombol **+ Mau dicoba** di tiap kartu (berubah menjadi "✓ Di daftar" bila sudah ada).
- Filter gender & asal merek tetap ada.
- **Belajar dari penilaian** (keputusan agent):
  - Parfum yang **sudah ada di daftar** (belum/sudah dicoba) **tidak muncul lagi** di ide.
  - Skor kandidat **+0,10 × kemiripan** dengan parfum yang dinilai **👍 Suka**, dan **−0,30 × kemiripan** dengan parfum yang dinilai **👎 Tidak suka** (kemiripan = cosine accords).
  - **😐 Biasa** hanya disembunyikan, tidak memengaruhi skor.

### F8. Daftar "Mau dicoba"
- Isi: parfum dari ide **atau dari pencarian katalog** (tombol "+ Tambah dari katalog").
- Tiap item: nama, merek, harga/ukuran (bila ada), accords, status: **Belum dicoba** · 👍 Suka · 😐 Biasa · 👎 Tidak suka.
- **Tandai sudah dicoba:** pilih penilaian + catatan singkat opsional (mis. "terlalu manis", "mirip Sauvage tapi lebih lembut"); tanggal coba tercatat otomatis.
- Penilaian bisa diubah; item bisa dihapus.
- Filter: Semua · Belum dicoba · Disukai. **Disukai = daftar keinginan** (tidak ada wishlist terpisah — YAGNI).
- Item 👍 punya tombol **"Sudah beli → tambah ke koleksi"**: membuka form botol dengan parfum itu terpilih; setelah disimpan, item **tetap** di daftar dengan tanda "Sudah dibeli" (riwayat).

### Data
- **DB pengguna v2 → v3 (additive):** tabel `TryItems(id, catalogId unik, addedAt, verdict nullable: like|meh|dislike, note nullable, triedAt nullable, boughtAt nullable)`. Nama/merek/accords diambil dari katalog lewat `catalogId`.
- **Katalog (baca-saja) v3:** kolom baru `accordsInferred` (true untuk parfum lokal yang accord-nya ditebak dari notes). Katalog dibangun ulang dengan skrip yang sama.
- **Cadangan:** tabel `try_items` ikut diekspor; cadangan v1/v2 tetap bisa diimpor.

### Kasus tepi
- Katalog berganti dan `catalogId` tidak ditemukan → item ditampilkan "Parfum tidak ditemukan di katalog" dan bisa dihapus.
- Parfum yang sudah ada di koleksi tidak muncul di ide (perilaku lama tetap).
- Koleksi kosong → ide berisi ajakan menambah parfum; daftar "Mau dicoba" tetap bisa dipakai lewat pencarian katalog.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** F7, F8, tab "Coba", migrasi v3, kolom katalog, cadangan v3.
- **Di luar cakupan:** wishlist terpisah, harga dari toko online, "Bandingkan notes", tahap 3–4.
- **Tidak boleh berubah:** koleksi, pemakaian, keuangan, Pakai apa hari ini, DNA Aroma, data pengguna lama.

### Pendekatan yang dipertimbangkan
| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Pakai ulang mesin rekomendasi + bingkai "kandidat untuk dicium" + belajar dari penilaian** | ide tetap muncul sendiri; makin dipakai makin pas; kode yang ada dipakai ulang | ide awal masih berbasis notes (dibuat jujur dengan label) | **Dipilih (agent)** |
| B. Hanya jelajah katalog dengan filter, tanpa ide otomatis | 100% tanpa klaim | pemohon merasa "ada yang kurang" (tanpa momen kejutan) | ditolak pemohon |
| C. Tetap rekomendasi "mirip" seperti sekarang | tanpa kerja | tidak akurat — alasan perubahan ini | ditolak |

## 4. Kriteria Penerimaan

- [ ] Tab bawah ketiga bernama "Coba" dengan sub-tab "Ide untuk dicoba" dan "Mau dicoba (n)".
- [ ] Menekan "+ Mau dicoba" menambah item dan parfum itu hilang dari ide.
- [ ] Parfum lokal ber-accord tebakan menampilkan "aroma diperkirakan dari notes".
- [ ] Menandai item 👎 menurunkan peringkat ide yang accord-nya mirip; 👍 menaikkannya.
- [ ] Item bisa ditandai, dinilai ulang, diberi catatan, dan dihapus; filter Belum/Disukai bekerja.
- [ ] "Sudah beli" pada item 👍 menambah parfum ke koleksi dan item tertanda "Sudah dibeli".
- [ ] Update dari DB v2 menjaga data; cadangan v1/v2/v3 bisa diimpor.
- [ ] Fitur lama di luar cakupan tidak berubah (seluruh test lama hijau).

## 5. Analisis Dampak *(diisi agent)*

| Area | Dampak | Bukti |
|---|---|---|
| Aplikasi Flutter | fitur baru `features/try_list/`; `features/recommendation/` diperluas (umpan balik, label); tab ketiga diganti | `lib/app/router.dart`, `lib/app/shell.dart` |
| Data pengguna | tabel `try_items` (additive), skema v3 | `lib/core/db/app_database.dart` |
| Katalog | kolom `accords_inferred`, `kCatalogVersion` 3, katalog dibangun ulang | `lib/core/catalog/catalog_database.dart`, `tool/build_catalog.dart` |
| Cadangan | tabel baru + toleransi versi lama | `lib/features/backup/data/backup_service.dart` |
| Dependensi | tidak ada paket baru | `pubspec.yaml` |

- **Risiko utama:** migrasi v2→v3 di HP berisi data (diuji dengan file DB nyata seperti tahap 1).
- **Perubahan MERUSAK terdeteksi?** tidak (tab Rekomendasi diganti, tidak ada data yang hilang).

## 6. Rencana *(ringkas; rinci di rencana implementasi terpisah)*

1. Katalog: kolom `accordsInferred` + build ulang; repository `getByIds`.
2. DB v3: tabel `try_items`, repository, migrasi, cadangan v3.
3. Logika: umpan balik pada skor ide + pengecualian; teks alasan baru.
4. UI: tab "Coba" (ide + daftar), sheet penilaian, "Sudah beli" → form botol.

## 7. Pengujian dan Verifikasi

- **Unit test:** pengecualian & bobot umpan balik, teks alasan, migrasi v2→v3, cadangan v1/v2/v3, `getByIds`, builder `accordsInferred`.
- **Widget test:** tambah ke daftar → hilang dari ide; tandai dicoba + catatan; filter.
- **Uji manual:** di HP pemohon.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| — | | |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** tab "Rekomendasi" diganti tab "Coba" (sub-tab Ide untuk dicoba & Mau dicoba). Ide memakai mesin lama dengan alasan "layak dicium", label "aroma diperkirakan dari notes", pengecualian item daftar, dan bobot umpan balik 👍 (+0,10) / 👎 (−0,30). Daftar mendukung penilaian + catatan, filter, tambah dari katalog, hapus, dan "Sudah beli" → form botol.
- **Dibuat:** `lib/features/try_list/` (domain, data, ui), test terkait.
- **Diubah:** katalog (`accords_inferred`, `kCatalogVersion` 3, `getByIds`, katalog dibangun ulang 28,8 MB), DB pengguna v3 (`try_items`), cadangan (peta versi tabel), `recommender.dart` (umpan balik + teks), `recommendation_providers.dart`, `add_perfume_screen.dart` (`initial`), router `/coba`, label tab.
- **Dihapus:** `lib/features/recommendation/ui/recommendation_screen.dart` (diganti `ideas_tab.dart`).
- **Diverifikasi:** `flutter analyze` bersih; `flutter test` 163/163; migrasi v2→v3 dengan file DB nyata.
- **Belum diverifikasi:** uji manual di HP; rasa "belajar" dengan data penilaian nyata.
- **Tindak lanjut:** Tahap 3 (Rekap Parfumku).

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-11-14
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tab Rekomendasi diganti tab "Coba"; tabel `try_items` (skema v3); kolom katalog `accords_inferred`.
