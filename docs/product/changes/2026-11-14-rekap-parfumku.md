# PRD Perubahan: Tahap 3 — "Rekap Parfumku"

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-11-14-rekap-parfumku.md` |
| **Tipe** | `Fitur baru` |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-11-14 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (kode selesai; menunggu uji pemohon di emulator) |
| **Ukuran (diisi agent)** | sedang: tanpa tabel baru; logika rekap + layar cerita (story) + kartu beranda |

## 1. Ringkasan dan Alasan

- **Tujuan:** fitur yang **membuat kagum** dan ingin dipamerkan, seperti "Spotify Wrapped", memakai data pemakaian, koleksi, keuangan, dan daftar coba milik pengguna sendiri (akurat, tanpa tebakan).
- **Bagian dari rencana 4 tahap** (tahap 3 dari 4). Tahap 4 (widget layar utama) di luar PRD ini.

## 2. Rincian Fitur Baru

### F9. Rekap per periode
- **Periode:** per **bulan** (default: bulan berjalan) dan per **tahun**; pengguna bisa mundur ke bulan/tahun sebelumnya.
- **Isi rekap** (semua dihitung dari data yang sudah ada):

  | Kartu | Isi | Sumber |
  |---|---|---|
  | Pembuka | "Rekap Parfumku · November 2026" | — |
  | Total | jumlah semprot, total ml terpakai, **hari memakai parfum** dari total hari periode | log pemakaian |
  | Rekor | **hari beruntun terpanjang** memakai parfum | log pemakaian |
  | Juara | 3 parfum paling sering dipakai (ml), juara #1 ditonjolkan | log pemakaian |
  | Aroma | keluarga aroma dominan periode ini (dari DNA Aroma, dibobot ml) + kalimat singkat | log + accords |
  | Kebiasaan | lebih sering siang/malam/kapan saja (aturan 60% yang sama dengan DNA) | log pemakaian |
  | Koleksi | botol baru dibeli, botol **dihabiskan** (status Habis dengan pemakaian terakhir di periode), botol dijual | botol, penjualan |
  | Uang | belanja, penjualan, pengeluaran bersih | keuangan |
  | Petualangan | parfum dicoba di toko & yang disukai | daftar Mau dicoba |
  | Penutup | ringkasan 1 layar → tombol **Bagikan** sebagai gambar | semua di atas |

- Kartu yang datanya kosong **dilewati** (mis. tidak ada penjualan → kartu Koleksi hanya menampilkan yang ada; tidak ada daftar coba → kartu Petualangan tidak tampil).
- Periode tanpa pemakaian sama sekali → layar "Belum ada cukup data untuk periode ini".

### Tampilan (keputusan agent)
- **Layar cerita** layar penuh yang digeser kiri/kanan (seperti Instagram Story/Wrapped), tiap kartu berwarna latar berbeda dari token tema, indikator halaman di atas, angka besar.
- **Pintu masuk:** kartu "Rekap <Bulan>" di **Beranda**; pada **tanggal 1–7** kartu berubah menjadi *"Rekap <bulan lalu> sudah siap! 🎉"* dan membuka rekap bulan lalu.
- **Bagikan:** kartu penutup diekspor sebagai PNG (fungsi bagikan yang sudah ada).

### Data
- **Tanpa tabel/kolom baru.** "Botol dihabiskan" memakai botol berstatus Habis yang pemakaian terakhirnya jatuh di periode (aplikasi belum mencatat tanggal status berubah — keterbatasan diterima).

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** F9 (logika, layar cerita, kartu beranda, bagikan).
- **Di luar cakupan:** notifikasi "rekap siap" (aplikasi belum punya notifikasi), perbandingan dengan teman, tahap 4.
- **Tidak boleh berubah:** semua fitur & data yang ada.

### Pendekatan yang dipertimbangkan
| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Layar cerita geser (Wrapped)** | paling "wah", satu fakta per layar, enak dibagikan | lebih banyak kerja UI | **Dipilih (agent)** |
| B. Satu halaman ringkasan panjang | cepat dibuat | terasa seperti laporan, kurang kagum | ditolak |

## 4. Kriteria Penerimaan

- [ ] Rekap bulan berjalan menampilkan total semprot, ml, hari memakai, rekor beruntun, 3 parfum teratas — angka cocok dengan data contoh.
- [ ] Periode bisa diganti ke bulan/tahun sebelumnya.
- [ ] Kartu tanpa data dilewati; periode tanpa pemakaian menampilkan pesan "belum ada cukup data".
- [ ] Tanggal 1–7, kartu beranda menawarkan rekap bulan lalu.
- [ ] Kartu penutup bisa dibagikan sebagai gambar.
- [ ] Fitur lama tidak berubah (seluruh test lama hijau).

## 5. Analisis Dampak *(diisi agent)*

| Area | Dampak | Bukti |
|---|---|---|
| Aplikasi Flutter | fitur baru `features/recap/`; kartu baru di beranda; rute `/rekap` | `lib/app/router.dart`, `home_screen.dart` |
| Data | tidak ada perubahan skema; satu query pemakaian per rentang waktu (baca saja) | `collection_repository.dart` |
| UI | warna kartu cerita ditambahkan ke `AppTokens` | `app_tokens.dart` |
| Dependensi | tidak ada paket baru | `pubspec.yaml` |

- **Perubahan MERUSAK terdeteksi?** tidak.

## 6. Rencana *(ringkas; rinci di rencana implementasi terpisah)*

1. Logika murni rekap: periode, total, hari memakai, rekor beruntun, juara, aroma, kebiasaan, koleksi, uang, petualangan (unit test).
2. Data: pemakaian per rentang + provider rekap.
3. UI: layar cerita + kartu penutup + bagikan; kartu beranda (aturan tanggal 1–7).

## 7. Pengujian dan Verifikasi

- **Unit test:** seluruh logika rekap, termasuk batas periode (akhir bulan, tahun kabisat) dan rekor beruntun yang melewati batas periode.
- **Widget test:** layar cerita menampilkan kartu sesuai data; kartu kosong dilewati; kartu beranda tanggal 1–7.
- **Uji manual:** di HP pemohon.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| — | | |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** Rekap Parfumku per bulan/tahun sebagai layar cerita geser (pembuka, total, rekor beruntun, juara, aroma, kebiasaan, koleksi, uang, petualangan, penutup + Bagikan). Kartu tanpa data dilewati. Kartu Beranda menawarkan rekap bulan lalu pada tanggal 1–7. Tombol `<`/`>` dan "Bulanan/Tahunan" di bilah atas.
- **Dibuat:** `lib/features/recap/` (domain + ui), test terkait.
- **Diubah:** `app_tokens.dart` (`recapBackgrounds`), `router.dart` (`/rekap?y=&m=`), `home_screen.dart` (kartu rekap), `test/helpers/snapshots.dart` (`purchaseDate`).
- **Diverifikasi:** `flutter analyze` bersih; `flutter test` 176/176. APK tidak dibangun (aturan pemohon).
- **Belum diverifikasi:** tampilan & tombol Bagikan di emulator/HP.
- **Tindak lanjut:** Tahap 4 (widget layar utama).

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-11-14
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tidak ada.
