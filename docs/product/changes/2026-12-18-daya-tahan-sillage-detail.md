# PRD Perubahan: Daya tahan dan sillage di detail parfum

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-18-daya-tahan-sillage-detail.md` |
| **Tipe** | `Fitur baru` (mode ringkas) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-18 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (selesai 2026-12-18, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | kecil: 1 widget baru + 1 baris di layar detail |

## 1. Ringkasan dan Alasan

- **Tujuan:** layar detail parfum (Koleksi) menampilkan daya tahan dan sillage dari data katalog baru ([2026-12-18-katalog-fragrantica-2026.md](2026-12-18-katalog-fragrantica-2026.md)), supaya data itu terpakai.
- **Siapa terdampak:** pengguna yang membuka detail parfum koleksi.

### A. Fitur baru
- **Alur:** buka detail parfum → di bawah accord dan notes muncul kartu "Kata pengguna Fragrantica" berisi dua baris: Daya tahan (skala 1–5) dan Sillage (skala 1–4), masing-masing dengan kata (mis. "Tahan lama"), nilai (mis. 3,4/5), dan batang kemajuan.
- **Aturan:** data dibaca dari katalog lewat `catalogId` parfum. Kartu tidak tampil bila parfum dimasukkan manual (tanpa `catalogId`), bila katalog tidak punya nilainya (suara terlalu sedikit), atau bila nama dan merek di katalog tidak cocok dengan parfum koleksi (nomor katalog bergeser setelah katalog dibangun ulang). Bila hanya satu nilai ada, hanya baris itu yang tampil.
- **Data:** kolom `longevity` dan `sillage` yang sudah ada di katalog v4; tidak ada data baru.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** widget `CatalogTraits` dan satu baris di `perfume_detail_screen.dart`.
- **Di luar cakupan:** porsi musim, layar Coba, pilihan katalog saat menambah parfum, rekomendasi.
- **Tidak boleh berubah:** data pengguna, skema, perilaku detail parfum selain kartu baru.

## 4. Kriteria Penerimaan

- [ ] Parfum koleksi hasil pilihan katalog yang punya data menampilkan kartu dengan nilai yang sama dengan katalog.
- [ ] Parfum manual tidak menampilkan kartu dan layout tidak bergeser.
- [ ] Parfum dengan `catalogId` yang menunjuk parfum lain tidak menampilkan kartu.
- [ ] Layar lain tidak berubah.

## 9. Hasil

- **Dibuat:** `lib/features/collection/ui/catalog_traits.dart` · **Diubah:** `perfume_detail_screen.dart` (impor + satu baris).
- **Diverifikasi:** `flutter analyze` bersih. **Belum diverifikasi:** tampilan di perangkat; test tidak dijalankan.
- **Tindak lanjut / utang teknis:** `catalogId` di data pengguna (`perfumes`, `try_items`) adalah nomor urut katalog yang berubah tiap katalog dibangun ulang; daftar Coba dan pengecualian rekomendasi yang dibuat sebelum katalog v4 bisa menunjuk parfum lain. Perlu PRD terpisah (kunci yang stabil, mis. kunci pencarian).

## 10. Persetujuan

- **Disetujui oleh:** pemohon (permintaan langsung 2026-12-18) · **Perubahan merusak:** tidak ada.
