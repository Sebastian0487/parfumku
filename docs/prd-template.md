# PRD Perubahan: <judul singkat>

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/<YYYY-MM-DD>-<slug>.md` |
| **Tipe** | `Fitur baru` · `Perombakan desain` · `Perbaikan bug` · `Refaktor/teknis` · `Lainnya` (pilih satu) |
| **Pemohon** | `<nama>` · **Tanggal:** `<>` · **Prioritas:** `<tinggi/sedang/rendah>` |
| **Status** | `Draf` → `Ditinjau` → `Disetujui` → `Dikerjakan` → `Selesai` / `Dibatalkan` |
| **Ukuran (diisi agent)** | `<kecil: 1-2 file · sedang · besar: lintas lapisan>` |

<!--
=====================================================================
CARA PAKAI (hapus blok ini dan blok tipe yang tidak dipakai setelah menyalin template)
=====================================================================
Template ini dipakai SETIAP ada perubahan pada project. Disalin ke docs/product/changes/<tanggal>-<slug>.md.

KAPAN WAJIB
- Wajib: fitur baru, perombakan desain, perubahan skema/kontrak API, refaktor besar, perubahan lintas lapisan.
- MODE RINGKAS (bug kecil/jelas, perubahan 1-2 file): isi hanya Bagian 1, blok tipe, Bagian 3 ("Tidak boleh berubah"), Bagian 4, dan Bagian 9.
- Perubahan sepele (typo, teks): tidak perlu PRD; cukup satu pesan.

SIAPA MENGISI APA
- PEMOHON (manusia): Bagian 1-4 dan blok tipe. Boleh singkat dan tidak rapi; tulis niat dan batasan. Agent boleh merapikan dari deskripsi bebas, tetapi TIDAK boleh mengarang niat atau aturan bisnis.
- AGENT: Bagian 5 (analisis dampak) dan 6 (rencana) dari dokumen teknis + kode, lalu Bagian 7 (pengujian) dan 8 (pertanyaan). Setelah selesai, Bagian 9.
- Keputusan di Bagian 8 dan persetujuan di Bagian 10 hanya oleh pemohon.

ALUR
1. Pemohon mengisi Bagian 1-4 -> Status `Draf`.
2. Agent membaca PRD ini + HANYA dokumen teknis yang relevan (project-map, data-model, api-contract, design-system, glossary), tanpa menebak; mengisi Bagian 5-7; menaruh semua pertanyaan dalam SATU pesan (juga di Bagian 8) -> Status `Ditinjau`.
3. Pemohon menjawab dan menyetujui (Bagian 10) -> Status `Disetujui`.
4. GERBANG: agent TIDAK menulis atau mengubah kode sebelum Status `Disetujui`. Perubahan yang termasuk "Wajib Tanya Dulu" (AGENT_CONTEXT Bagian 9) butuh persetujuan eksplisit di Bagian 10.
5. Agent mengerjakan sesuai Bagian 6 -> Status `Dikerjakan`; berhenti dan bertanya bila temuan baru mengubah cakupan/risiko (jangan melebar diam-diam).
6. Selesai: agent mengisi Bagian 9, memperbarui dokumen teknis yang terdampak (satu baris), Status `Selesai`.

ATURAN
- Bukti: Bagian 5 berasal dari dokumen teknis/kode yang dibaca. Tidak yakin -> `?` + alasan; tidak ada -> `? tidak ditemukan`.
- Hemat token: PRD ini maksimal ±1-2 layar setelah blok tak terpakai dihapus.

PROMPT PENGERJAAN (contoh)
  "Kerjakan docs/product/changes/<berkas>.md. Baca PRD itu dan dokumen teknis yang relevan saja.
   Isi Bagian 5-8 dan ajukan pertanyaan dalam satu pesan. Jangan menulis kode sebelum Status = Disetujui."
=====================================================================
-->

## 1. Ringkasan dan Alasan

- **Masalah / tujuan:** `<apa yang ingin dicapai atau diperbaiki, 1-3 kalimat>`
- **Siapa terdampak:** `<peran pengguna / bagian aplikasi>`
- **Nilai / akibat bila tidak dikerjakan:** `<singkat>`

## 2. Rincian Khusus Tipe (hapus blok yang tidak dipakai)

### A. Fitur baru
- **Pengguna & peran:** `<>`
- **Alur (langkah demi langkah):** 1. `<>` 2. `<>` 3. `<>`
- **Aturan bisnis:** `<validasi, batas, perhitungan, status yang terlibat>`
- **Data yang dibutuhkan:** `<apa yang disimpan/ditampilkan; sudah ada atau baru?>`
- **Kasus tepi / kondisi gagal:** `<offline, data kosong, ditolak, dua kali kirim, dll>`

### B. Perombakan desain
- **Layar/komponen terdampak:** `<>`
- **Sekarang → diinginkan:** `<perilaku/tampilan sekarang> → <yang diinginkan>`
- **Referensi visual:** `<Figma/URL/tangkapan layar/folder>`
- **Boleh diubah:** `<token/komponen/layar yang boleh>` · **Tidak boleh diubah:** `<>`
- **Responsif & aksesibilitas:** `<ukuran layar, teks besar, mode gelap bila relevan>`

### C. Perbaikan bug
- **Gejala:** `<apa yang terjadi>` · **Diharapkan:** `<apa seharusnya>`
- **Langkah reproduksi:** 1. `<>` 2. `<>` 3. `<>`
- **Lingkungan:** `<versi aplikasi, perangkat/OS, flavor, backend, akun/peran>`
- **Bukti:** `<pesan error, log (tanpa data pribadi), tangkapan layar>`
- **Frekuensi & dampak:** `<selalu/kadang; siapa terdampak; mulai sejak kapan/versi>`
- **Dugaan penyebab (opsional, tandai dugaan):** `<>`

### D. Refaktor / teknis / performa / dependensi
- **Motivasi:** `<>` · **Ruang lingkup:** `<modul/file>`
- **Jaminan:** perilaku yang terlihat pengguna **tidak berubah** (tulis apa yang harus tetap sama).
- **Ukuran keberhasilan:** `<metrik sebelum → sesudah, mis. waktu muat, jumlah rebuild, ukuran app>`

### E. Lainnya (konfigurasi, rilis, dokumentasi, integrasi)
- **Tujuan & cakupan:** `<>`

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** `<>`
- **Di luar cakupan (jangan dikerjakan):** `<>`
- **Tidak boleh berubah:** `<perilaku, tampilan, tabel, endpoint, kontrak yang harus tetap utuh>`

## 4. Kriteria Penerimaan

Dapat diuji, satu baris per butir. Bagian ini penentu "selesai".

- [ ] `<Diberikan ... ketika ... maka ...>`
- [ ] `<kasus tepi: ...>`
- [ ] Fitur/tampilan lama di luar cakupan tidak berubah
- [ ] `<untuk bug: langkah reproduksi tidak lagi menghasilkan gejala; ada test yang mencegah kambuh>`

## 5. Analisis Dampak *(diisi agent, dengan bukti)*

| Area | Dampak | Bukti (dokumen/berkas) |
|---|---|---|
| Aplikasi Flutter (fitur/file terdampak) | `<>` | `<project-map: ...>` |
| Data / skema | `<tidak ada · tabel/kolom baru (additive) · mengubah yang ada (MERUSAK)>` | `<data-model: ...>` |
| API / kontrak | `<tidak ada · endpoint baru · mengubah yang ada (MERUSAK)>` | `<api-contract: ...>` |
| UI / token / komponen | `<komponen dipakai ulang · baru>` | `<design-system: ...>` |
| Backend/admin lain | `<>` | |
| Notifikasi / izin / keamanan / privasi | `<>` | |
| Kompatibilitas versi aplikasi lama | `<aman · perlu versi baru/force update>` | |

- **Risiko utama:** `<>`
- **Perubahan MERUSAK terdeteksi?** `<tidak | ya: rinci → wajib persetujuan eksplisit di Bagian 10>`

## 6. Rencana *(diisi agent)*

1. `<langkah berurutan>` (urutan aman: skema/backend additive → aplikasi)
2. `<>`

- **File baru:** `<path + tujuan>`
- **File lama yang disentuh (sekecil mungkin):** `<path + alasan satu kalimat>`
- **Perintah yang akan perlu dijalankan:** `<migrasi, pub get, build_runner, dll>`
- **Hal yang perlu persetujuan (AGENT_CONTEXT Bagian 9):** `<daftar, atau "tidak ada">`

## 7. Pengujian dan Verifikasi *(diisi agent)*

- **Test otomatis ditambah:** `<unit/widget/integration/API>`
- **Regresi:** `<test/suite yang harus tetap hijau>`
- **Uji manual (langkah singkat):** `<>`
- **Verifikasi visual (bila UI):** `<preview/golden/tinjau pemohon>`

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| `<>` | | |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** `<apa yang dikerjakan>`
- **Dibuat:** `<file>` · **Diubah:** `<file + alasan>`
- **Perintah yang perlu dijalankan pemohon:** `<>`
- **Diverifikasi:** `<apa yang dijalankan dan hasilnya>` · **Belum diverifikasi:** `<>`
- **Dokumen teknis diperbarui:** `<project-map / data-model / api-contract / design-system / glossary: ya/tidak>`
- **Tindak lanjut / utang teknis:** `<>`

## 10. Persetujuan

- **Disetujui oleh:** `<nama>` · **Tanggal:** `<>`
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** `<daftar, atau "tidak ada">`
