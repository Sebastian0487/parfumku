# PRD Perubahan: Bandingkan parfum, saran sesuai waktu, biaya per pakai, bagikan kartu botol

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-20-bandingkan-musim-biaya-bagikan.md` |
| **Tipe** | `Fitur baru` (mode ringkas, 4 fitur kecil) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-20 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (selesai 2026-12-20, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | sedang: 1 layar baru, 2 widget baru, 3 berkas domain baru, perubahan kecil di 4 berkas lama |

## 1. Ringkasan dan Alasan

- **Tujuan:** memakai data katalog Fragrantica 2026 (musim, daya tahan, sillage) dan data pemakaian yang sudah ada untuk empat hal baru.
- **Siapa terdampak:** semua pengguna; tidak ada perubahan skema atau data pengguna.

### A. Bandingkan dua parfum
- **Alur:** Koleksi → ikon "Bandingkan" (atau detail parfum → "Bandingkan dengan…") → pilih parfum A dan B (dari koleksi atau katalog) → hasil.
- **Hasil:** persentase kemiripan aroma (kemiripan kosinus bobot accord), accord yang sama dan yang hanya dimiliki salah satu, notes yang sama, lalu baris daya tahan, sillage, musim terkuat, dan harga per ml.
- **Aturan:** data daya tahan/sillage/musim hanya dari katalog; parfum koleksi memakainya bila `catalogId` menunjuk parfum yang namanya sama (pola yang sama dengan `CatalogTraits`). Baris yang datanya tidak ada pada salah satu sisi ditampilkan "—".

### B. Saran "Pakai Hari Ini" menurut waktu
- **Alur:** kartu "Pakai apa hari ini?" otomatis condong ke parfum yang cocok dengan waktu sekarang; muncul keterangan kecil dan alasan "Pas untuk siang/malam".
- **Aturan:** pagi dan siang (05.00–16.00) condong ke porsi musim spring+summer, malam (19.00–05.00) ke autumn+winter, sore netral. Bila katalog tidak punya musim, dipakai keluarga aroma dari accord (segar/bunga untuk siang, manis/hangat/kayu untuk malam); bila itu juga kosong, tidak ada bonus. Bonus hanya menggeser urutan; parfum tidak pernah disingkirkan karena waktu. Pemilihan suasana yang sudah ada tidak berubah.
- **Catatan:** Indonesia tropis, jadi "musim" diterjemahkan menjadi siang hangat vs malam sejuk, bukan empat musim.

### C. Biaya per pakai
- **Alur:** Keuangan → bagian "Biaya per pakai": daftar botol berharga beli, diurutkan dari yang paling hemat.
- **Aturan:** biaya per pakai = harga beli ÷ jumlah hari pakai (hari kalender yang punya catatan semprot); biaya per semprot = harga beli ÷ total semprot. Botol yang belum pernah dipakai ditaruh di bawah dengan keterangan "Belum dipakai". Botol tanpa harga beli tidak ikut.

### D. Bagikan kartu botol
- **Alur:** ikon "Bagikan" di detail parfum dan di Beranda → pratinjau kartu → "Bagikan" membuka menu bagikan sistem dengan gambar PNG.
- **Isi kartu:** botol (bentuk dan warna pilihan Beranda, atau Klasik bila belum dipilih) dengan sisa cairan, nama, merek, tiga accord teratas. Tanpa harga dan tanpa data pribadi.
- **Catatan:** rekap sudah punya tombol bagikan di kartu penutup; tidak diubah.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** folder baru `features/compare/` (domain, UI), `features/today/domain/day_part.dart`, `features/finance/domain/cost_per_use.dart` + bagian UI di layar Keuangan, `features/bottle/ui/bottle_share_card.dart`; perubahan kecil di `today_picker.dart`, `today_providers.dart`, `today_card.dart`, `collection_screen.dart`, `perfume_detail_screen.dart`, `home_hero.dart`, `finance_screen.dart`, `router.dart`.
- **Di luar cakupan:** cuaca langsung (butuh internet), bandingkan lebih dari dua parfum, foto botol, mengubah kartu rekap.
- **Tidak boleh berubah:** skema, data pengguna, perilaku "Pakai Hari Ini" bila waktu tidak diberikan (tes lama tetap berlaku).

## 4. Kriteria Penerimaan

- [ ] Bandingkan: dua parfum dari koleksi dan dari katalog bisa dipilih; kemiripan 100% untuk parfum yang sama; baris tanpa data menampilkan "—".
- [ ] Saran waktu: siang menaikkan parfum segar, malam menaikkan parfum hangat/manis; tanpa data musim dan accord, urutan tidak berubah.
- [ ] Biaya per pakai: botol 1 hari pakai berharga Rp100.000 → Rp100.000/pakai; botol belum dipakai di bawah; botol tanpa harga tidak muncul.
- [ ] Bagikan: kartu tampil di pratinjau dan membuka menu bagikan dengan gambar.
- [ ] Layar dan alur lain tidak berubah.

## 9. Hasil

- **Dibuat:** `features/compare/` (`domain/compare.dart`, `ui/compare_screen.dart`, `ui/compare_picker.dart`), `today/domain/day_part.dart`, `finance/domain/cost_per_use.dart`, `finance/ui/cost_per_use_section.dart`, `bottle/ui/bottle_share_card.dart`, `bottle/ui/bottle_share_sheet.dart`; tes `compare_test`, `day_part_test` (termasuk pemilihan Hari Ini dengan waktu), `cost_per_use_test`; parameter `purchasePrice` di `test/helpers/snapshots.dart`.
- **Diubah:** lihat bagian 3.
- **Diverifikasi:** `flutter analyze` bersih. **Belum diverifikasi:** tampilan di perangkat; test ditulis tetapi tidak dijalankan (aturan proyek: pemohon menguji sendiri).
- **Tindak lanjut:** musim pada "Pakai Hari Ini" memakai pemetaan siang/malam; bila ingin musim kemarau/hujan, perlu keputusan produk terpisah.

## 10. Persetujuan

- **Disetujui oleh:** pemohon (permintaan langsung 2026-12-20, "kerjakan no 4–7") · **Perubahan merusak:** tidak ada.
