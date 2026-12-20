# PRD Perubahan: Ide Coba dimuat bertahap dan dihitung di latar belakang

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-20-ide-coba-bertahap.md` |
| **Tipe** | `Perbaikan performa` (mode ringkas) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-20 · **Prioritas:** tinggi |
| **Status** | `Dikerjakan` (disetujui 2026-12-20: "setuju, 100 per tab, pakai tombol tampilkan 5 lagi"; selesai, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | kecil–sedang: 1 berkas domain baru, perubahan di 4 berkas lama |

## 1. Ringkasan dan Alasan

- **Masalah:** tab "Ide untuk dicoba" lama sekali menampilkan hasil. Penyebab (dari ukuran data dan alur kode, belum diukur di perangkat): tiap perhitungan memuat **34.819 parfum populer** (173 ribu baris accord, 272 ribu baris notes) ke memori, lalu menyalin seluruh objek itu ke isolate latar belakang. Dua tab (Sesuai seleramu, Keluar dari kebiasaan) dihitung sekaligus padahal hanya satu terlihat, dan hasilnya dibuang tiap pindah tab.
- **Tujuan:** hasil muncul cepat, tampil **5 ide dulu**, dan pengguna menambah **5 lagi** lewat tombol sampai ide habis.
- **Siapa terdampak:** semua pengguna menu Coba. Tidak ada perubahan skema atau data pengguna.

## 2. Perilaku

- **Tampilan:** daftar menampilkan 5 ide pertama. Di bawahnya tombol **"Tampilkan 5 lagi"** (angka menyesuaikan sisa, mis. "Tampilkan 3 lagi"). Setelah semua tampil, muncul teks "Itu semua ide untuk saat ini".
- **Batas "habis":** **100 ide per tab** (naik dari 30). Peringkat sesudah itu dianggap tidak relevan.
- **Reset:** mengganti tab (Sesuai seleramu / Keluar dari kebiasaan) atau filter (gender, asal) mengembalikan tampilan ke 5 ide pertama.
- **Perhitungan:** hanya untuk tab yang dibuka. Pembacaan katalog dan penilaian dilakukan di isolate yang **membuka basis data katalog sendiri**, sehingga objek katalog tidak disalin antar-isolate; hanya 100 hasil yang dikirim kembali.
- **Tab "Keluar dari kebiasaan"** tidak membaca notes katalog (tidak dipakai di penilaiannya), sehingga lebih ringan.
- **Hasil disimpan** selama aplikasi hidup per kombinasi (tab, gender, asal) dan dihitung ulang bila data koleksi, pemakaian, atau daftar Coba berubah; pindah tab bolak-balik tidak menghitung ulang.
- **Tidak berubah:** rumus skor, filter, alasan teks, tombol "+ Mau dicoba", tab "Mau dicoba".

## 3. Pendekatan

| Pendekatan | Keterangan |
|---|---|
| Hanya paging di UI | Tidak dipilih: daftar sudah dibangun malas, jadi biaya utama (memuat dan menyalin 35 ribu parfum) tidak berkurang. |
| **Hitung di isolate yang membuka katalog sendiri + paging 5 (dipilih)** | Menghilangkan penyalinan besar dan kerja ganda; paging hanya memotong daftar 100 hasil. |
| Prafilter kandidat lewat SQL | Tidak dipilih: mengubah hasil rekomendasi; bisa jadi tindak lanjut bila masih lambat. |

## 4. Ruang Lingkup dan Batasan

- **Dalam cakupan:** `catalog_repository.dart` (`loadRecommendationCandidates` menerima `withNotes`), `db_providers.dart` (berkas katalog dipakai bersama), `recommendation/domain/ranking.dart` (baru), `recommendation_providers.dart`, `ideas_tab.dart`, `test/helpers/test_app.dart` (override), dan tes terkait.
- **Di luar cakupan:** rumus rekomendasi, tab "Mau dicoba", skema katalog dan aplikasi.
- **Tidak boleh berubah:** hasil peringkat untuk masukan yang sama (selain batas 100 dan hilangnya notes pada tab Keluar dari kebiasaan yang memang tak dipakai).

## 5. Kriteria Penerimaan

- [ ] Tab Ide menampilkan 5 ide pertama; "Tampilkan 5 lagi" menambah 5 sampai habis; lalu "Itu semua ide untuk saat ini".
- [ ] Ganti tab atau filter mengembalikan ke 5 ide.
- [ ] Hanya tab yang dibuka yang dihitung; pindah tab bolak-balik tidak menghitung ulang.
- [ ] Maksimal 100 ide per tab; urutan sama dengan sebelumnya untuk masukan yang sama.
- [ ] Waktu tunggu pertama terasa jauh lebih singkat (dinilai pemohon di perangkat).

## 9. Hasil

- **Dibuat:** `features/recommendation/domain/ranking.dart` (`RankingJob`, `rankIdeas`), `test/features/recommendation/ranking_test.dart`, `test/features/try_list/ideas_paging_test.dart`.
- **Diubah:** `catalog_repository.dart`, `db_providers.dart` (`catalogFileProvider`), `recommendation_providers.dart` (kunci provider kini memuat tab; `rankingRunnerProvider`), `ideas_tab.dart` (paging 5), `test/helpers/test_app.dart`, `recommendation_providers_test.dart`.
- **Diverifikasi:** `flutter analyze` bersih. **Belum diverifikasi:** semua tes ditulis/disesuaikan tetapi tidak dijalankan (aturan proyek), kecepatan di perangkat.
- **Putaran kedua (pemohon melaporkan ±23 detik saat pertama dibuka):** kandidat kini dibaca langsung dengan `sqlite3` (`core/catalog/catalog_raw_loader.dart`, tanpa pemetaan Drift per baris; `sqlite3` dijadikan dependensi langsung, versi sama 3.5.2), kelayakan memakai `search_key` katalog (bukan menghitung ulang `foldForSearch` 35 ribu kali), nilai `accordMap` dihitung sekali per kandidat. Hasil peringkat tidak berubah. Log waktu tahap (`Berkas katalog siap`, `Ide …: muat … ms, nilai … ms`) dicetak di konsol untuk diagnosis. Tes baru: `catalog_raw_loader_test.dart`.
- **Putaran ketiga (hasil ukur pemohon: berkas katalog 1,2 dtk + muat 3,8 dtk + nilai 1,4 dtk ≈ 6,4 dtk):** hasil terakhir per (tab, gender, asal) disimpan di `ideas_cache.json` (folder dukungan aplikasi; maks. 12 entri; dibuang bila `kCatalogVersion` berubah). Saat tab dibuka, hasil tersimpan langsung ditampilkan (tanpa ide yang kini sudah dimiliki atau masuk daftar Coba), sementara perhitungan baru berjalan di belakang dan menggantikannya lalu disimpan. `recommendationsProvider` kini `StreamProvider`; UI memakai `skipLoadingOnReload`. Hanya pembukaan pertama sejak pemasangan yang menunggu penuh. Berkas baru: `recommendation/data/ideas_cache_store.dart`; tes: `ideas_cache_test.dart`.
- **Catatan pengukuran:** angka 23 detik kemungkinan diambil di emulator mode debug (Dart JIT, jauh lebih lambat dari rilis); pengukuran yang adil memakai `flutter run --profile` atau `--release`.
- **Tindak lanjut bila masih lambat:** prafilter kandidat lewat SQL (butuh keputusan karena bisa mengubah hasil).

## 10. Persetujuan

- **Disetujui oleh:** pemohon (2026-12-20) · **Perubahan merusak:** tidak ada.
