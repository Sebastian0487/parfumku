# PRD Perubahan: MVP Pengelola Koleksi Parfum

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-11-13-mvp-pengelola-parfum.md` |
| **Tipe** | `Fitur baru` |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-11-13 · **Prioritas:** tinggi |
| **Status** | `Dikerjakan` (kode selesai; menunggu uji manual & katalog asli) |
| **Ukuran (diisi agent)** | besar: aplikasi baru, lintas lapisan (data lokal, dataset, logika, UI) |

## 1. Ringkasan dan Alasan

- **Masalah / tujuan:** Pemohon punya ±20 parfum dan tidak punya cara mudah mengetahui sisa isi tiap botol, kapan habis, apakah koleksinya berat sebelah, parfum apa yang cocok dibeli berikutnya, dan berapa total uang yang sudah keluar.
- **Siapa terdampak:** pengguna umum (bukan kolektor/ahli) — untuk sekarang pemohon sendiri dan teman dekat (APK dibagikan langsung, **tidak** dirilis ke Play Store).
- **Nilai:** keputusan pakai/beli parfum berdasarkan data, bukan perasaan.

## 2. Rincian Fitur Baru

### Pengguna & peran
Satu pengguna per HP. Tanpa akun, tanpa login.

### F0. Koleksi (dasar semua fitur)
- Tambah parfum: **cari di dataset** (nama/merek) → pilih → notes & accords terisi otomatis. Bila tidak ada (mis. parfum lokal): **input manual** nama, merek, dan pilih accords/notes dari daftar yang ada di dataset.
- Satu **parfum** bisa punya beberapa **botol** (beli ulang, decant). Tiap botol: ukuran (ml), sisa awal (ml), ml per semprot, tanggal mulai, status `aktif` / `habis` / `terjual`.

### F1. Pencatatan pemakaian
- Alur: buka parfum → tombol **Semprot** (tiap ketuk +1, ada penghitung dan −1) → **Simpan** → tercatat `jumlah semprot × ml/semprot` pada tanggal-jam sekarang (bisa diubah untuk catat mundur).
- **ml per semprot:** default 0,1 ml; bisa diubah per botol. **Kalibrasi:** pengguna isi "sisa sekarang kira-kira X ml" → aplikasi menghitung ulang ml/semprot = (sisa awal − X) / total semprot sejak mulai, lalu menyetel sisa ke X.
- **Perkiraan habis:** sisa ml ÷ rata-rata ml/hari selama 30 hari terakhir (bila data < 7 hari: pakai seluruh riwayat dan tandai "perkiraan kasar"). Tampil: "±4 bulan lagi (Mar 2027)". Tanpa pemakaian → "belum bisa diperkirakan".
- Riwayat pemakaian per botol bisa dilihat dan dihapus (salah input).

### F2. Saran keseimbangan koleksi
- Kelompokkan botol aktif per **accord utama** (dari dataset/manual).
- Sebuah accord dianggap **menumpuk** bila: porsinya ≥ 30% koleksi aktif **dan** rata-rata sisa botolnya ≥ 70% isi (contoh pemohon: banyak citrus yang masih di atas 80 ml). *Ambang = keputusan agent, disimpan sebagai konstanta agar mudah diubah.*
- Saran yang ditampilkan: "Koleksi citrus Anda menumpuk (6 botol, rata-rata sisa 82%). Habiskan dulu, atau coba aroma lain seperti: woody, gourmand." — accord yang disarankan = accord yang porsinya paling kecil/nol di koleksi.
- Tampil di beranda sebagai kartu, plus halaman profil aroma (persentase per accord).
- **Botol terbengkalai** (disetujui pemohon): botol aktif tanpa pemakaian ≥ 6 bulan (dihitung dari pemakaian terakhir, atau tanggal mulai bila belum pernah dipakai; ambang bisa diatur — *default 6 bulan = keputusan agent*) → kartu "Parfum A belum dipakai 12 bulan, sisa 90 ml. Pakai atau jual?" dengan tombol **Semprot** dan **Jual** (menuju F4) serta **Abaikan** (sembunyikan 3 bulan).

### F3. Rekomendasi parfum
- Tombol **Rekomendasi** → dua tab:
  - **Sesuai seleramu:** parfum dataset yang paling mirip dengan **profil aroma** pengguna.
  - **Coba yang baru:** parfum yang kuat di accord yang kurang di koleksi (selaras dengan F2), tetapi tetap berkualitas baik.
- **Profil aroma** = gabungan berbobot: 40% koleksi (accords semua botol aktif) + 60% pemakaian 30 hari terakhir (accords dibobot ml yang dipakai). Bila belum ada pemakaian: 100% koleksi.
- Kemiripan = kesamaan accords (bobot utama) dan notes (bobot tambahan) antara profil dan tiap parfum dataset.
- Selalu **kecualikan** parfum yang sudah dimiliki. Hanya parfum **populer** (mudah dibeli, terutama di Indonesia) yang ditampilkan.
- **Prioritas brand lokal Indonesia & Timur Tengah** (keputusan pemohon), mis. lokal: HMNS, Mykonos, Velixir; Timur Tengah: Afnan, Khadlaj, Zimaya, Ahmed Al Maghribi, dll.
  - Tiap merek diberi **kelompok asal**: `Lokal` · `Timur Tengah` · `Designer` · `Niche`. Pengaturan "kelompok favorit" (default: Lokal + Timur Tengah) memberi skor tambahan; kelompok lain tetap muncul bila sangat mirip.
  - **Populer diukur relatif per kelompok** (persentil jumlah rating di dalam kelompoknya), karena brand lokal punya jumlah rating jauh lebih kecil daripada designer global.
  - **Dataset lokal kurasi** (`assets/` JSON, dipelihara di repo): parfum lokal & Timur Tengah yang sedang hype tapi tidak/kurang ada di dataset Kaggle. Draf awal disusun agent dari situs resmi/katalog publik (nama, merek, accords, notes, tanda `populer`), **ditinjau pemohon**; bisa ditambah kapan saja lewat update APK.
- Tiap hasil disertai **alasan**: "Mirip *Dior Sauvage* yang sering Anda pakai minggu ini (citrus, aromatic)".
- Filter opsional: gender (pria/wanita/unisex), kelompok asal.

### F4. Pembelian & penjualan
- **Pembelian** (melekat pada botol): harga (Rp), tanggal, toko/sumber (opsional).
- **Penjualan:** hanya **satu botol utuh** (keputusan pemohon; contoh: parfum A sisa 90 ml, dibeli setahun lalu, tak terpakai → dijual). Dicatat: harga jual, tanggal, sisa ml saat dijual, catatan. Status botol → `terjual`, keluar dari koleksi aktif (riwayat tetap tersimpan). Jual sebagian/decant **tidak** didukung.
- Ringkasan: total belanja, total penjualan, pengeluaran bersih, per bulan/tahun; **harga per ml** tiap botol.

### Beranda
Kartu: parfum paling sering dipakai minggu ini, botol yang hampir habis, saran keseimbangan (F2), total pengeluaran bulan ini; akses cepat ke Semprot.

### Data yang dibutuhkan (semua baru)
- **DB pengguna (baca-tulis):** parfum, botol, pemakaian, kalibrasi, pembelian, penjualan, pengaturan.
- **DB dataset (baca-saja, ikut APK):** parfum dataset (nama, merek, negara, gender, tahun, rating, jumlah rating), notes (top/middle/base), accords, **tabel merek → kelompok asal** — diolah sekali dari CSV Kaggle **digabung dengan dataset lokal kurasi**.
- Parfum pengguna menyimpan `dataset_id` (bila dari dataset) **dan** salinan accords/notes sendiri, sehingga tetap utuh bila dataset diganti.

### Kasus tepi
- Koleksi kosong → beranda berisi ajakan menambah parfum; rekomendasi meminta minimal 1 parfum.
- Semprot melebihi sisa → sisa jadi 0, botol ditawarkan ditandai `habis`.
- Parfum manual tanpa accords → tidak ikut F2/F3, diberi tanda "lengkapi notes".
- HP ganti/hilang → hanya aman bila pengguna rutin **ekspor cadangan**.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** F0–F4, beranda, ekspor/impor cadangan (satu file, dibagikan via share sheet Android), UI bahasa Indonesia, mata uang Rupiah, Android saja.
- **Di luar cakupan (MVP):** akun/login, sinkronisasi cloud, rilis Play Store, iOS, fitur sosial antar-teman, foto botol, pengingat/notifikasi, harga pasar atau toko untuk rekomendasi, pembaruan dataset tanpa update aplikasi.
- **Anti-tujuan:** butuh internet untuk fungsi apa pun; mencatat semprotan butuh lebih dari ±3 ketukan dari beranda; bahasa/istilah ahli parfum yang membingungkan pengguna awam.
- **Tidak boleh berubah:** — (proyek baru; hanya `lib/main.dart` bawaan yang akan diganti).

### Pendekatan yang dipertimbangkan
| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Offline penuh** — SQLite lokal + dataset dibundel di APK + ekspor cadangan | gratis, tanpa internet/login, paling cepat jadi | data per HP; dataset diperbarui lewat update APK; APK +10–30 MB | **Dipilih pemohon** |
| B. Cloud (Supabase) + login | sinkron antar-HP, dataset bisa diperbarui dari server | perlu server, login, internet; berlebihan untuk pemakaian pribadi | ditolak untuk sekarang |

Kode dipisah per lapisan (repository) agar sinkronisasi cloud bisa ditambah nanti tanpa bongkar ulang. Dataset Kaggle (hasil scraping Fragrantica, lisensi tidak jelas/non-komersial) **aman untuk pemakaian pribadi**, tapi **harus ditinjau ulang** bila kelak ingin rilis publik.

## 4. Kriteria Penerimaan

- [ ] Diberikan dataset terpasang, ketika mencari "sauvage", maka parfum Dior Sauvage muncul dan bisa ditambahkan dengan accords terisi otomatis.
- [ ] Parfum yang tidak ada di dataset bisa ditambahkan manual beserta accords.
- [ ] Ketika menekan Semprot 4× lalu Simpan pada botol 100 ml dengan 0,1 ml/semprot, maka sisa menjadi 99,6 ml dan riwayat bertambah satu entri.
- [ ] Kalibrasi "sisa 60 ml" menyetel sisa = 60 dan menghitung ulang ml/semprot.
- [ ] Perkiraan habis tampil setelah ada pemakaian; tanpa pemakaian tampil "belum bisa diperkirakan".
- [ ] Dengan koleksi ≥30% citrus yang rata-rata sisa ≥70%, kartu saran keseimbangan citrus muncul beserta accord alternatif.
- [ ] Rekomendasi tidak pernah menampilkan parfum yang sudah dimiliki; tiap hasil punya alasan.
- [ ] Tab "Coba yang baru" berisi parfum dengan accord yang porsinya kecil di koleksi.
- [ ] Dengan kelompok favorit default, mayoritas rekomendasi teratas berasal dari brand Lokal/Timur Tengah; parfum dari dataset lokal kurasi bisa dicari dan direkomendasikan.
- [ ] Menjual satu botol mengubah statusnya menjadi `terjual`, menghilangkannya dari koleksi aktif, dan menambah total penjualan.
- [ ] Total belanja/penjualan/pengeluaran bersih benar untuk data contoh; harga per ml benar.
- [ ] Ekspor cadangan → hapus data aplikasi → impor → semua data kembali.
- [ ] Semua fitur berjalan dalam mode pesawat.

## 5. Analisis Dampak *(diisi agent)*

| Area | Dampak | Bukti |
|---|---|---|
| Aplikasi Flutter | semua baru; `lib/main.dart` bawaan diganti | `lib/` hanya berisi `main.dart` |
| Data / skema | DB lokal baru (additive) + DB dataset baca-saja | tidak ada skema sebelumnya |
| API / kontrak | tidak ada (offline) | — |
| UI / token / komponen | semua baru | `docs/deisgn/design-system.md` masih template |
| Dependensi | paket baru di `pubspec.yaml` (saat ini hanya `cupertino_icons`) | `pubspec.yaml` |
| Privasi | data hanya di HP; file cadangan berisi riwayat belanja → pengguna yang memegang | — |
| Kompatibilitas | aplikasi baru; migrasi skema DB lokal disiapkan sejak v1 | — |

- **Risiko utama:** dataset Kaggle kemungkinan minim brand lokal Indonesia dan rilisan terbaru (brand lokal lebih banyak tercatat di Parfumo daripada Fragrantica) → ditutup dengan dataset lokal kurasi, yang perlu dirawat manual; ukuran APK; mutu rekomendasi tergantung kualitas accords.
- **Perubahan MERUSAK terdeteksi?** tidak.

## 6. Rencana *(ringkas; rinciannya di rencana implementasi terpisah)*

Keputusan teknis (keputusan agent, boleh dikoreksi):
- **State management:** `flutter_riverpod` · **Router:** `go_router` · **DB lokal:** `drift` (SQLite, migrasi terkelola) · **Dataset:** file SQLite terpisah di `assets/`, disalin ke penyimpanan app saat pertama kali jalan, dibuka baca-saja, dengan indeks pencarian teks.
- **Pengolahan dataset:** skrip satu kali di `tool/` (CSV Kaggle → SQLite: normalisasi nama, pecah notes/accords ke tabel relasi). Kandidat: dataset Kaggle "Fragrantica.com Fragrance Dataset" (± puluhan ribu parfum, kolom notes top/middle/base + main accords + rating) — **diverifikasi saat implementasi**; pemohon mengunduh CSV-nya (Kaggle butuh login).
- **Struktur:** per fitur (`collection`, `usage`, `balance`, `recommendation`, `finance`, `backup`), tiap fitur: data (repository) → logika (perhitungan murni, mudah dites) → UI.
- **Logika murni yang dites unit:** konversi semprot→ml, kalibrasi, perkiraan habis, deteksi accord menumpuk, botol terbengkalai, profil aroma, skor kemiripan, ringkasan keuangan.
- **Tampilan mudah dirombak (permintaan pemohon):** UI dibuat tipis — layar hanya menampilkan data dari provider, tanpa perhitungan. Warna, font, jarak, radius dikumpulkan di satu berkas tema (token) + komponen bersama, sehingga perombakan tampilan berikutnya cukup menyentuh tema/widget tanpa mengubah logika dan data.

Urutan: dataset → DB lokal + koleksi (F0) → pemakaian (F1) → keuangan (F4) → keseimbangan (F2) → rekomendasi (F3) → beranda → cadangan.

- **Hal yang perlu persetujuan:** penambahan dependensi di atas; penggantian `lib/main.dart` bawaan.

## 7. Pengujian dan Verifikasi

- **Unit test:** semua logika murni di Bagian 6.
- **Widget test:** alur Semprot (ketuk → simpan → sisa berubah).
- **Uji manual:** pasang APK debug di HP pemohon, masukkan ±20 parfum nyata, jalankan semua kriteria Bagian 4, termasuk mode pesawat.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| Penjualan sebagian (decant ke teman) perlu dicatat, atau cukup jual satu botol utuh? | Cukup satu botol utuh | 2026-11-13 |
| Rekomendasi boleh berisi parfum yang sulit dibeli di Indonesia? | Hanya yang populer; utamakan brand lokal (HMNS, Mykonos, Velixir, …) dan Timur Tengah (Afnan, Khadlaj, Zimaya, Ahmed Al Maghribi, …) | 2026-11-13 |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** F0–F4, botol terbengkalai, beranda, pengaturan, dan cadangan ekspor/impor selesai di branch `feat/mvp` (13 task, satu commit per task).
- **Dibuat:** `lib/app/`, `lib/core/` (tema, format, katalog, DB), `lib/features/{collection,usage,finance,insights,recommendation,home,settings,backup}/`, `tool/` (pembangun katalog + data kurasi), `assets/catalog/catalog.db`, 99 test di `test/`.
- **Diubah:** `lib/main.dart` (diganti), `pubspec.yaml` (dependensi + asset), `.gitignore` (`tool/data/raw/`, `.superpowers/`).
- **Katalog (2026-11-14):** dibangun dari `fra_perfumes.csv` (Fragrantica, 70.100 parfum) + `Parfume Lokal Indonesian.csv` (1.064 parfum lokal dengan harga) + 21 kurasi. Accord parfum lokal diturunkan dari hubungan note→accord di data Fragrantica (bobot kekhasan/lift). Parfum lokal tanpa rating dianggap "tersedia di toko" (ikut rekomendasi, skor popularitas netral 0,5). Harga & ukuran tampil di kartu rekomendasi (keputusan agent atas persetujuan pemohon). Notes hanya disimpan untuk parfum yang bisa direkomendasikan agar katalog 28,7 MB.
- **Perintah membangun ulang katalog:** `dart run tool/build_catalog.dart "tool/data/raw/fra_perfumes.csv" "tool/data/raw/Parfume Lokal Indonesian.csv"`.
- **Diverifikasi:** `flutter analyze` bersih; `flutter test` 99/99 lulus; `flutter build apk --release` sukses (60,3 MB).
- **Belum diverifikasi:** uji manual di HP (Bagian 4, termasuk mode pesawat dan ekspor→hapus→impor); rekomendasi di HP dengan data pribadi (sudah dicek lewat skrip: koleksi Sauvage+Orgsm → Club de Nuit Urban Elixir, Mykonos Crimson, dll.).
- **Dokumen teknis diperbarui:** tidak (menunggu bootstrap dokumen, lihat AGENTS.md).
- **Tindak lanjut / utang teknis:** Khadlaj tidak ada di dataset; `applicationId` & nama aplikasi; `--split-per-abi` untuk APK lebih kecil; edit notes parfum manual ("Lengkapi notes" baru berupa label).

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-11-13
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tidak ada. Disetujui: dependensi baru (Bagian 6), penggantian `lib/main.dart` bawaan, fitur botol terbengkalai.
