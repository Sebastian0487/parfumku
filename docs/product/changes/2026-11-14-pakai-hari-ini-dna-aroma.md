# PRD Perubahan: Tahap 1 — "Pakai apa hari ini?" + "DNA Aroma"

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-11-14-pakai-hari-ini-dna-aroma.md` |
| **Tipe** | `Fitur baru` |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-11-14 · **Prioritas:** tinggi |
| **Status** | `Dikerjakan` (kode selesai; menunggu uji manual di HP) |
| **Ukuran (diisi agent)** | sedang: 1 tabel baru (additive), 2 fitur baru, beranda & profil aroma diperluas |

## 1. Ringkasan dan Alasan

- **Masalah / tujuan:** Rekomendasi parfum baru dari data notes tidak akurat (notes sama ≠ wangi sama; akurasi butuh dicium langsung). Pemohon ingin fitur yang **membuat kagum, bermanfaat, dan nyaman**, memakai data yang akurat: koleksi dan pemakaian milik sendiri.
- **Bagian dari rencana 4 tahap** (disetujui pemohon 2026-11-14): (1) Pakai apa hari ini + DNA Aroma → (2) Ide untuk dicoba + daftar Mau dicoba (mengganti tab Rekomendasi) → (3) Rekap Parfumku → (4) widget layar utama. PRD ini **hanya tahap 1**.
- **Siapa terdampak:** pengguna (pemohon & teman).

## 2. Rincian Fitur Baru

### F5. "Pakai apa hari ini?" (Beranda)
- Alur: Beranda → pilih suasana: **Kerja · Santai · Kencan · Malam · Bebas** → muncul **1–3 parfum dari koleksi aktif** + alasan singkat → tap → sheet Semprot.
- **Suasana tiap parfum:** default **ditebak dari accords** (tabel di bawah); pengguna bisa **mengubahnya** di detail parfum ("Cocok untuk: …"). Pilihan pengguna selalu menang. *(Peta accord→suasana = keputusan agent; mudah diubah di satu berkas.)*

  | Accord | Suasana default |
  |---|---|
  | citrus, fresh, aquatic, green, aromatic, fresh spicy, lavender | Kerja, Santai |
  | sweet, vanilla, amber, warm spicy, oud, leather, tobacco | Kencan, Malam |
  | floral, white floral, rose, powdery, musky | Kerja, Kencan |
  | fruity | Santai, Kencan |
  | woody, earthy | semua |

  Satu parfum memakai suasana dari **2 accord teratasnya**; tanpa accord → semua suasana.
- **Urutan saran** (keputusan agent): parfum yang cocok suasana, lalu skor = lama tidak dipakai (hari, maks 60) × 1 + sisa botol (%) × 0,3. Parfum yang **sudah disemprot hari ini** tidak disarankan lagi. "Bebas" = semua parfum aktif.
- **Alasan** contoh: "Belum dipakai 3 minggu", "Masih 92% — ayo dipakai", "Cocok untuk kencan".
- Koleksi kosong → kartu tidak tampil.

### F6. "DNA Aroma" (mengganti layar Profil Aroma; kartu ringkas di Beranda)
- **Roda/donat aroma** berwarna: porsi accord dari profil aroma (40% koleksi + 60% pemakaian 30 hari, sama dengan logika yang sudah ada), maks 6 irisan + "lainnya".
- **Keluarga aroma** (untuk kalimat & warna): Segar (citrus, fresh, aquatic, green, aromatic, fresh spicy, lavender) · Manis (sweet, vanilla, caramel, fruity, gourmand) · Bunga (floral, white floral, rose, powdery) · Kayu (woody, earthy, oud, leather, tobacco) · Hangat (warm spicy, amber, musky).
- **Kalimat kepribadian** dari 2 keluarga teratas + pola waktu pakai, contoh: *"Kamu pencinta aroma **hangat & manis**, paling sering memakai parfum di **malam hari**."* Pola waktu: ≥ 60% semprotan 30 hari terakhir pukul 17.00–04.59 → "malam hari"; ≥ 60% pukul 05.00–16.59 → "siang hari"; selain itu → "kapan saja". Kalimat dari template tetap (tanpa internet).
- **Bagikan** kartu DNA sebagai gambar PNG lewat share sheet.
- Data belum cukup (tidak ada parfum dengan accord) → ajakan "Tambah parfum untuk melihat DNA Aroma-mu".
- Saran keseimbangan (F2) tetap tampil di layar ini.

### Data
- **Baru (additive):** tabel `PerfumeOccasions(perfumeId, occasion)` di DB pengguna untuk suasana pilihan pengguna; skema DB pengguna **v1 → v2** dengan migrasi `createTable`.
- **Cadangan:** ekspor menyertakan tabel baru; impor cadangan v1 tetap diterima (tabel baru kosong).

### Kasus tepi
- Semua parfum sudah dipakai hari ini → tampil "Semua parfum sudah dipakai hari ini 🎉".
- Tidak ada parfum yang cocok suasana → tampilkan yang paling lama tidak dipakai, dengan alasan "Tidak ada yang pas untuk suasana ini — coba yang lama tak dipakai".

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** F5, F6, editor suasana di detail parfum, migrasi DB v2, cadangan v2.
- **Di luar cakupan:** tahap 2–4; cuaca (butuh internet); perubahan tab Rekomendasi (tetap seperti sekarang sampai tahap 2).
- **Tidak boleh berubah:** pencatatan semprot, keuangan, saran keseimbangan, botol terbengkalai, data pengguna yang sudah ada (migrasi tanpa kehilangan data).

### Pendekatan yang dipertimbangkan
| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Suasana ditebak dari accords + bisa diubah pengguna** | langsung jalan tanpa input; pengguna tetap pegang kendali | tebakan awal bisa meleset | **Dipilih (agent)** |
| B. Pengguna wajib mengisi suasana tiap parfum | paling akurat | repot untuk 20 botol; fitur kosong sampai diisi | ditolak |
| C. Pakai kolom "situation" dataset lokal | data dari sumber | hanya untuk parfum lokal; Fragrantica tidak punya | dipakai nanti bila perlu |

## 4. Kriteria Penerimaan

- [ ] Memilih "Kencan" menampilkan ≤ 3 parfum aktif yang suasananya mencakup Kencan, masing-masing dengan alasan.
- [ ] Parfum yang disemprot hari ini tidak muncul di saran.
- [ ] Mengubah suasana parfum di detail langsung memengaruhi saran.
- [ ] DNA Aroma menampilkan roda aroma + kalimat; 70% semprotan malam → kalimat menyebut "malam hari".
- [ ] Tombol Bagikan menghasilkan gambar kartu DNA.
- [ ] Data lama tetap utuh setelah update aplikasi (migrasi v1→v2); cadangan v1 bisa diimpor.
- [ ] Fitur lama di luar cakupan tidak berubah (seluruh test lama tetap hijau).

## 5. Analisis Dampak *(diisi agent)*

| Area | Dampak | Bukti |
|---|---|---|
| Aplikasi Flutter | fitur baru `features/today/`, `features/insights/` diperluas; beranda & detail parfum ditambah komponen | `lib/features/` |
| Data / skema | tabel baru `perfume_occasions` (additive), skema v2 | `lib/core/db/app_database.dart` |
| Cadangan | daftar tabel + versi skema bertambah | `lib/features/backup/data/backup_service.dart` |
| UI | komponen baru (chip suasana, roda aroma, kartu DNA) memakai token tema | `lib/core/theme/app_tokens.dart` |
| Dependensi | tidak ada paket baru (roda aroma digambar `CustomPainter`; gambar via `RepaintBoundary` + `share_plus`) | `pubspec.yaml` |

- **Risiko utama:** migrasi DB di HP yang sudah berisi data → diuji dengan DB v1 nyata.
- **Perubahan MERUSAK terdeteksi?** tidak.

## 6. Rencana *(ringkas; rinci di rencana implementasi terpisah)*

1. Migrasi DB v2 + repository suasana + cadangan v2 (test migrasi dari DB v1).
2. Logika murni: peta accord→suasana, pemeringkat "Pakai apa hari ini", keluarga aroma, kalimat DNA, pola waktu (unit test).
3. UI: kartu "Pakai apa hari ini?" di beranda, editor suasana di detail parfum.
4. UI: layar DNA Aroma (roda + kalimat + bagikan), kartu ringkas di beranda.

## 7. Pengujian dan Verifikasi

- **Unit test:** semua logika murni di langkah 2; migrasi v1→v2; cadangan v1 & v2.
- **Widget test:** pilih suasana → saran tampil; editor suasana tersimpan.
- **Uji manual:** di HP pemohon dengan koleksi nyata.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| — | | |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** F5 "Pakai apa hari ini?" (kartu Beranda + pengatur suasana di detail parfum) dan F6 "DNA Aroma" (layar baru menggantikan Profil Aroma, kartu ringkas di Beranda, bagikan sebagai PNG) selesai di branch `feat/tahap1-pakai-hari-ini`.
- **Dibuat:** `lib/features/today/` (domain, data, ui), `lib/features/insights/domain/scent_dna.dart`, `lib/features/insights/ui/{dna_wheel,dna_card}.dart`, `lib/core/widgets/share_image.dart`, test terkait.
- **Diubah:** `app_database.dart` (tabel `perfume_occasions`, skema v2 + migrasi), `backup_service.dart` (tabel baru, cadangan v1 tetap diterima), `home_screen.dart`, `perfume_detail_screen.dart`, `scent_profile_screen.dart`, `insights_providers.dart`, `app_tokens.dart` (warna keluarga aroma).
- **Diverifikasi:** `flutter analyze` bersih; `flutter test` 143/143; migrasi v1→v2 diuji dengan file DB nyata.
- **Belum diverifikasi:** uji manual di HP; tombol Bagikan (butuh perangkat); tampilan roda di berbagai ukuran layar.
- **Dokumen teknis diperbarui:** tidak (menunggu bootstrap dokumen).
- **Tindak lanjut:** Tahap 2 (Ide untuk dicoba + Mau dicoba).

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-11-14
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tidak ada. Disetujui: tabel baru `perfume_occasions` (skema v2).
