# PRD Perubahan: Nomor katalog yang stabil antar pembangunan katalog

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-18-kunci-katalog-stabil.md` |
| **Tipe** | `Perbaikan bug` (data pengguna menunjuk parfum yang salah setelah katalog dibangun ulang) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-18 · **Prioritas:** sedang |
| **Status** | `Ditinjau` (menunggu keputusan Bagian 8 dan persetujuan Bagian 10) |
| **Ukuran (diisi agent)** | sedang: pembangun katalog + 1 migrasi data pengguna + pemulihan setelah impor cadangan |

## 1. Ringkasan dan Alasan

- **Masalah:** `catalog.db` dibangun dengan nomor urut otomatis (`autoIncrement`) sesuai urutan baris sumber. Data pengguna menyimpan nomor itu: `perfumes.catalog_id` (parfum koleksi dari pilihan katalog) dan `try_items.catalog_id` (daftar Coba). Tiap katalog dibangun ulang, nomor bergeser; nomor lama lalu menunjuk parfum lain.
- **Bukti:** `writeCatalog` memasukkan baris tanpa `id` (`catalog_builder.dart`); `catalogRepository.getByIds(items.map((i) => i.catalogId))` dan `getById` mengambil berdasarkan nomor itu (`try_providers.dart`, `recommendation_providers.dart`, `catalog_traits.dart`). Kunci pencarian `search_key` (`foldForSearch("nama merek")`) sudah unik karena `dedupeByKey`.
- **Gejala yang diharapkan hilang:** setelah katalog v4, daftar Coba dan "sudah dicoba/dibeli" bisa menampilkan parfum lain; pengecualian rekomendasi (`recommender.dart`, `recommendation_providers.dart`) meleset. Kartu daya tahan/sillage sudah dijaga dengan pencocokan nama+merek, tetapi layar lain belum.
- **Siapa terdampak:** pengguna yang sudah menyimpan parfum dari katalog atau mengisi daftar Coba sebelum katalog dibangun ulang.

## 2. Pendekatan yang dipertimbangkan

| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Nomor katalog diturunkan dari kunci pencarian** (hash 52-bit dari `search_key`, dipakai sebagai `id` saat membangun) | tidak ada skema baru di data pengguna; semua pemakai nomor (Coba, rekomendasi, detail, cadangan) otomatis stabil; perubahan kecil dan terpusat | nomor berubah bila nama atau merek di sumber data berubah (sama lemahnya dengan kunci teks); butuh sekali pemulihan data lama | **Usulan agent** |
| B. Kolom `catalog_key` (teks) di `perfumes` dan `try_items`, pencarian berdasarkan kunci | eksplisit dan mudah dibaca | skema data pengguna berubah (versi 4), semua pemakai `catalogId` diganti, cadangan lama perlu dikonversi | alternatif |
| C. Biarkan, hanya pengaman tampilan | tanpa kerja | daftar Coba dan rekomendasi tetap salah | ditolak |

## 3. Rincian (pendekatan A)

- **Fungsi:** `int stableCatalogId(String searchKey)`: FNV-1a 64-bit atas byte UTF-8 kunci, dipotong 52 bit agar aman sebagai bilangan bulat, 0 diganti 1. Satu fungsi di `lib/core/catalog/` yang dipakai pembangun dan aplikasi.
- **Pembangun:** `writeCatalog` mengisi `id: stableCatalogId(p.key)`; bila dua parfum menghasilkan nomor sama, pembangun berhenti dengan pesan galat (peluang ±1 dalam sejuta untuk 86 ribu parfum). Ukuran `catalog.db` hampir sama; `kCatalogVersion` naik ke 5 agar perangkat menyalin berkas baru.
- **Pemulihan data lama:**
  - `perfumes.catalog_id`: dihitung ulang dari `name` dan `brand` yang tersimpan (`stableCatalogId(foldForSearch('$name $brand'))`). Dijalankan sekali pada migrasi data pengguna versi 3 → 4 (tanpa perubahan skema) dan setelah impor cadangan lama (cadangan membawa `catalogId` lama; `backup_service.dart`).
  - `try_items.catalog_id`: tidak menyimpan nama atau merek, jadi tidak bisa dipulihkan dari data itu. Lihat pertanyaan 1.
- **Pengaman tampilan:** `catalog_traits.dart` tetap mencocokkan nama dan merek.

## 4. Ruang Lingkup dan Batasan

- **Dalam cakupan:** fungsi nomor stabil, `writeCatalog`, `kCatalogVersion`, migrasi dan pemulihan `perfumes.catalog_id`, pemulihan setelah impor cadangan.
- **Di luar cakupan:** mengubah skema tabel data pengguna, mengganti kunci menjadi teks (pendekatan B), mengubah pencarian katalog, mengubah isi katalog.
- **Tidak boleh berubah:** koleksi, botol, pemakaian, transaksi, perilaku layar lain; kolom dan nama tabel data pengguna.

## 5. Kriteria Penerimaan

- [ ] Membangun katalog dua kali dari sumber yang sama menghasilkan `id` yang sama untuk setiap parfum.
- [ ] Menambah parfum dari katalog, lalu membangun ulang dan memasang katalog baru: detail parfum dan Coba tetap menunjuk parfum yang sama.
- [ ] Parfum koleksi lama (nama dan merek ada di katalog) terhubung kembali ke baris katalog yang benar setelah pembaruan aplikasi.
- [ ] Mengimpor cadangan lama tidak membuat parfum menunjuk baris katalog yang salah.
- [ ] Parfum manual (`catalog_id` kosong) tidak berubah.
- [ ] Pembangun gagal dengan pesan jelas bila ada tabrakan nomor.

## 6. Analisis Dampak

| Area | Dampak | Bukti |
|---|---|---|
| Aplikasi Flutter | `catalog_database.dart` (versi), `app_database.dart` (migrasi 3 → 4 tanpa tabel baru), `backup_service.dart` (panggil pemulihan setelah impor), fungsi baru di `lib/core/catalog/` | kode dibaca 2026-12-18 |
| Data / skema | data pengguna: nilai kolom `perfumes.catalog_id` ditulis ulang, skema tetap; katalog: `id` bukan lagi berurutan | `app_database.dart`, `catalog_builder.dart` |
| Kompatibilitas | pengguna lama: nomor `try_items.catalog_id` lama tidak berlaku lagi (lihat pertanyaan 1) | `try_repository.dart` |
| Test | test yang memakai `writeCatalog` dan membaca `.id` dari hasil tetap jalan; test yang mengandaikan nomor berurutan perlu dicek (`catalog_repository_test.dart` memakai `first.id`/`sauvage.id` dan nomor 99999 untuk "tidak ada") | `test/core/catalog/catalog_repository_test.dart` |

- **Risiko utama:** (1) migrasi menulis ulang data pengguna: harus idempoten dan hanya menyentuh `catalog_id`. (2) Nama non-Latin menghasilkan kunci kosong sehingga bertabrakan; ini sudah terjadi pada `dedupeByKey` (hanya satu yang bertahan), jadi tidak ada tabrakan nomor baru. (3) Perubahan nama/merek pada dataset di masa depan mengganti nomor parfum itu.
- **Perubahan MERUSAK terdeteksi?** ya, ringan: nomor `try_items.catalog_id` lama tidak bisa dipulihkan (pertanyaan 1). Perlu persetujuan eksplisit di Bagian 10. Migrasi data pengguna juga termasuk "wajib tanya dulu".

## 7. Rencana

1. `stableCatalogId` + `writeCatalog` mengisi `id`, deteksi tabrakan, `kCatalogVersion` = 5.
2. Fungsi pemulihan `perfumes.catalog_id` (dipanggil dari migrasi `app_database.dart` dan setelah impor cadangan).
3. Bangun ulang `assets/catalog/catalog.db` (agent menjalankan, seperti PRD katalog).
4. `flutter analyze`; tidak ada test baru (aturan pemohon); test lama yang mungkin terdampak dicatat.

- **File baru:** `lib/core/catalog/stable_catalog_id.dart`.
- **File lama yang disentuh:** `tool/catalog/catalog_builder.dart`, `lib/core/catalog/catalog_database.dart`, `lib/core/db/app_database.dart`, `lib/features/backup/data/backup_service.dart`, `assets/catalog/catalog.db`.
- **Perintah:** `dart run tool/build_catalog.dart "tool/data/raw/perfumes.csv" "tool/data/raw/Parfume Lokal Indonesian.csv"`, `flutter analyze`.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| Daftar Coba lama (`try_items`) tidak bisa dipulihkan karena tidak menyimpan nama atau merek. Pilihan: (a) dikosongkan saat pembaruan (usulan; yang sudah dibeli atau dinilai hilang), (b) dibiarkan dan tampil sebagai "parfum tidak ditemukan" sampai Anda hapus manual. Apakah ada data Coba yang penting, atau hanya data uji? | | |
| Pendekatan A (nomor dari hash, tanpa skema baru) atau B (kolom `catalog_key`, skema baru)? Usulan: A. | | |
| Agent boleh membangun ulang katalog dan menjalankan perintah di atas sendiri? | | |

## 9. Hasil *(diisi agent setelah selesai)*

## 10. Persetujuan

- **Disetujui oleh:** `<pemohon>` · **Tanggal:** `<>`
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** `<pemulihan atau pengosongan try_items; migrasi data pengguna>`
