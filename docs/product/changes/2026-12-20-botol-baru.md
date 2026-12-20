# PRD Perubahan: 8 bentuk botol baru

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-20-botol-baru.md` |
| **Tipe** | `Fitur baru` (mode ringkas) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-20 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (selesai 2026-12-20, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | kecil: 8 nilai enum + 8 siluet + 2 gaya tutup |

## 1. Ringkasan dan Alasan

- **Tujuan:** menambah pilihan botol di Beranda, terinspirasi siluet botol parfum populer, supaya pengguna punya lebih banyak variasi.
- **Siapa terdampak:** pengguna yang memilih bentuk botol di pengaturan Beranda.

### A. Fitur baru
- **Alur:** Profil → pengaturan Beranda → pilih bentuk botol → lembar pilihan kini menampilkan 19 bentuk (11 lama + 8 baru).
- **Bentuk baru (siluet botol parfum populer, tanpa nama atau logo merek):** Menara (bahu lonceng, tutup perak meruncing berpuncak bulat, alas melebar; diukur dari foto referensi pemohon), Koin (blok kaca tebal, tutup drum gelap berpita emas), Amfora (vas berleher panjang, cincin dan tutup emas), Beralur (persegi panjang, tutup emas berlekuk), Batangan (batang emas bersisi miring), Attar (labu bulat, tutup kubah bawang emas), Bersudut (persegi bersudut potong, stopper kaca segi delapan, label putih), Berfaset (sudut dipotong, tutup emas lebar berpita).
- **Label di lembar pilihan:** diganti jadi "Insp. by Creed", "Insp. by LV", "Insp. by Dior", "Insp. by YSL", "Insp. by Rabanne", "Insp. by Attar", "Insp. by Chanel", "Insp. by Versace" (permintaan pemohon). Hanya teks label; gambar botol tetap tanpa nama atau logo. Nama enum tidak berubah. Label dibatasi 2 baris di `_ShapeSheet`.
- **Label 11 bentuk lama:** ikut diganti ke pola yang sama (Dior Sauvage, Marc Jacobs, CK One, Armani, Flowerbomb, J.P. Gaultier, Tom Ford, Bvlgari, Hermès, Byredo, Margiela). Bentuk lama tidak digambar dari referensi tertentu, jadi nama ini perkiraan kemiripan terdekat. Gambar dan nama enum tidak berubah.
- **Hiasan baru:** pelat label kosong (tanpa teks) dan garis tambahan, digambar lewat `BottlePaths.label` dan `BottlePaths.lines`.
- **Tutup baru:** `silverTall`, `octagon`, `goldDisc`, `bar`, `ribbed`, `wideGold`, `drum`, `crown` di `bottle_ornaments.dart`.
- **Data:** bentuk disimpan sebagai nama enum di slot Beranda; nama baru ditambahkan di akhir, nama lama tidak berubah. Nama tak dikenal tetap jatuh ke `kotak`.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** `bottle_shape.dart` (enum, `CapStyle`, `bottlePaths`), `bottle_ornaments.dart` (baru: tutup dan label) dan satu pemanggilan di `bottle_painter.dart`.
- **Di luar cakupan:** bentuk lama, skema, layar lain. Lembar pilihan memakai `BottleShape.values`, jadi tidak diubah.

## 4. Kriteria Penerimaan

- [ ] Lembar pilihan bentuk menampilkan 8 botol baru dan bisa digulir.
- [ ] Tiap bentuk baru tampil utuh (tutup tidak terpotong, cairan mengisi badan) pada 0%, 60%, 100%.
- [ ] Bentuk lama dan pilihan tersimpan sebelumnya tidak berubah.

## 9. Hasil

- **Dibuat:** `bottle_ornaments.dart`, PRD ini · **Diubah:** `bottle_shape.dart`, `bottle_painter.dart`.
- **Diverifikasi:** `flutter analyze` bersih. **Pratinjau:** siluet dirender lewat skrip Python di luar aplikasi untuk menyetel proporsi. **Belum diverifikasi:** tampilan di perangkat; test tidak dijalankan.
- **Tindak lanjut:** proporsi tiap siluet kemungkinan perlu disetel setelah dilihat langsung.

## 10. Persetujuan

- **Disetujui oleh:** pemohon (permintaan langsung 2026-12-20) · **Perubahan merusak:** tidak ada.
