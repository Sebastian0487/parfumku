# PRD Perubahan: Desain baru — Beranda botol, navigasi Semprot, profil & preferensi

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-11-14-desain-beranda-botol.md` |
| **Tipe** | `Perombakan desain` (+ sedikit fitur: profil lokal, preferensi Beranda) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-11-14 · **Prioritas:** tinggi |
| **Status** | `Selesai` (2026-11-16; diuji & dijalankan oleh pemohon) |
| **Ukuran (diisi agent)** | besar: tema global, Beranda baru, navigasi, 2 layar baru |

## 1. Ringkasan dan Alasan

- **Tujuan:** tampilan yang **minimalis tapi playful** untuk anak muda tanpa terasa kekanak-kanakan bagi pria dewasa, dengan **botol parfum beranimasi** sebagai ciri khas aplikasi (sketsa pemohon 2026-11-14).
- **Acuan desain:** skill *hallmark* (tema "Hum": kertas & tinta) dan *ui-ux-pro-max* (font Outfit, aturan aksesibilitas & sentuhan).

## 2. Rincian

### B. Perombakan desain

**Sistem visual (berlaku ke seluruh aplikasi lewat token tema):**
- Latar krem `#F8F5EC` (+ lapisan 2 `#F1EDE1`), tinta `#1B1F27`, teks sekunder `#5D636D`, garis `#E3DDCC`.
- Aksen, satu tugas masing-masing, tanpa gradien antar-aksen: **pir** `#E8D33A` (tepi `#BBA21C`) = tombol utama & Semprot · **biru** `#2E64C9` = tautan/fokus · **koral** `#F2675E` = satu peringatan menonjol · **mint** `#7BD9A1` = hal positif/tumbuh.
- Font: **Outfit** (Google Fonts, lisensi OFL) **dibundel di aplikasi** (offline), berat 500/600/700. Judul 600 dengan tracking rapat; label huruf biasa (bukan kapital berjarak).
- Tombol "kartu tebal": radius 16, tepi bawah solid 5 px; ditekan → tepi 1 px + turun 4 px + getar halus. Kartu radius 24, bayangan lembut.
- **Tanpa emoji sebagai ikon**: 👍😐👎 (daftar coba), 🌙☀️✨ (rekap), 🎉 diganti ikon Material.
- Animasi hanya posisi/opacity/ukuran cairan; **"kurangi animasi"** di HP → langsung keadaan akhir.

**Beranda baru (layar pertama):**
- Kiri atas: avatar (foto/inisial) + nama profil → halaman Profil. Kanan atas: ikon preferensi → halaman Preferensi.
- Tengah: **botol besar** parfum utama: siluet sesuai bentuk pilihan, **cairan** setinggi sisa botol dengan permukaan bergelombang halus, **persentase** di tengah cairan. Warna cairan = warna keluarga aroma parfum (segar/manis/bunga/kayu/hangat; lainnya abu hangat).
- Kiri botol: **nama parfum vertikal** (diputar 90°), besar; terlalu panjang → lanjut ke kolom kedua; masih panjang → dipotong "…".
- Kanan botol: tombol **▷** pindah ke parfum berikutnya (berputar 1→2→3→1); penanda titik "1 dari 3" di bawah botol; geser kiri/kanan juga bisa.
- Di bawah (scroll): konten Beranda yang sudah ada (Pakai apa hari ini, Rekap, DNA, terbengkalai, hampir habis, pengeluaran), restyle ke sistem baru.
- Koleksi kosong → botol kosong bergaris putus-putus + ajakan "Tambah parfum pertama".

**Navigasi bawah:**
- Beranda · Koleksi · **[Semprot]** · Coba · Keuangan. Tombol Semprot bulat besar pir di tengah, menonjol ke atas.
- **Hanya tampil di Beranda**; di tab lain tersembunyi (animasi turun & pudar) dan navigasi menjadi 4 menu rata.
- **Tap Semprot = +1 semprot** pada parfum utama (botol aktif pertama dari parfum itu) — cairan turun, persentase berubah, getar halus, snackbar "1 semprot tercatat · Batalkan". **Tekan lama** = buka sheet Semprot (pilih jumlah/waktu). *(keputusan agent, konsisten dengan widget)*
- Parfum utama tanpa botol aktif → tombol nonaktif.

### A. Fitur pendukung
- **Profil (lokal):** nama + foto (dipilih dari galeri lewat pemilih file yang sudah ada, disalin ke penyimpanan aplikasi) atau inisial. Berisi juga menu yang dipindah dari Pengaturan (cadangan data, asal merek favorit, ambang terbengkalai) dan tempat **"Masuk dengan Google — segera hadir"** (nonaktif).
- **Preferensi Beranda:** pilih **maks 3 parfum** (dari koleksi aktif) dan **bentuk botol** untuk masing-masing, urutan bisa diubah. Belum diatur → otomatis 3 parfum teratas "Semprot cepat" dengan bentuk "Kotak klasik".
- **5 bentuk botol** (siluet umum di pasaran, bukan tiruan merek): **Kotak klasik** · **Bulat** · **Tabung tinggi** · **Flask pipih** · **Oktagonal** — masing-masing badan + leher + tutup, cairan mengikuti bentuk badan.

### Data
- Tanpa tabel baru. Disimpan di tabel `settings` (sudah ada): `profileName`, `profilePhotoPath`, `homeSlots` (JSON: daftar `{perfumeId, shape}` maks 3).
- Cadangan otomatis ikut (tabel settings sudah dicadangkan). Foto profil **tidak** ikut cadangan (hanya path) — keterbatasan diterima.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** token tema + font, Beranda baru + botol beranimasi, navigasi dengan Semprot, Profil lokal, Preferensi Beranda, penggantian emoji, restyle otomatis lewat tema untuk layar lain.
- **Di luar cakupan:** login Google (tahap tersendiri), mode gelap, bentuk botol unggahan pengguna, restyle mendalam per layar selain Beranda (menyusul bila perlu).
- **Tidak boleh berubah:** data & logika semua fitur; perilaku widget.
- **Paket/aset baru:** file font Outfit (diunduh sekali dari Google Fonts ke `assets/fonts/`). Tidak ada paket Dart baru.

### Pendekatan yang dipertimbangkan
| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Botol digambar kode (`CustomPainter` + path vektor), cairan di-clip ke badan botol** | ringan, tajam di semua ukuran, warna & bentuk bebas, tanpa aset | menggambar 5 path dengan tangan | **Dipilih (agent)** |
| B. Gambar/animasi Lottie per botol | bisa sangat detail | butuh aset per bentuk & per warna, tidak bisa menampilkan level arbitrer dengan mudah | ditolak |

## 4. Kriteria Penerimaan

- [ ] Beranda menampilkan botol parfum utama dengan cairan setinggi sisa (persentase sama dengan data) dan nama vertikal.
- [ ] Tap Semprot → +1 semprot tercatat, cairan turun beranimasi, "Batalkan" menghapus catatan itu.
- [ ] ▷ dan geser berpindah di antara maks 3 parfum; penanda 1/2/3 sesuai.
- [ ] Tombol Semprot hanya terlihat di Beranda.
- [ ] Preferensi: memilih parfum & bentuk botol mengubah Beranda; tanpa preferensi tampil 3 teratas.
- [ ] Profil: nama & foto tersimpan dan tampil di Beranda.
- [ ] Tidak ada emoji yang dipakai sebagai ikon.
- [ ] Seluruh test lama hijau (teks yang berubah disesuaikan).

## 5. Analisis Dampak *(diisi agent)*

| Area | Dampak | Bukti |
|---|---|---|
| Tema | `app_tokens.dart`, `app_theme.dart` diganti nilai; font baru | `lib/core/theme/` |
| Beranda | `home_screen.dart` dirombak (konten lama dipindah ke bawah) | `lib/features/home/ui/` |
| Navigasi | `shell.dart` (tombol tengah, sembunyi di luar Beranda) | `lib/app/shell.dart` |
| Baru | `features/bottle/` (bentuk + painter + animasi), `features/profile/`, preferensi Beranda | — |
| Pengaturan | menu dipindah ke Profil; rute `/pengaturan` tetap mengarah ke Profil | `router.dart` |
| Test | widget test yang mencari teks/emoji lama disesuaikan | `test/` |

- **Risiko utama:** tampilan hanya bisa dinilai di emulator (tanpa build APK di sesi ini); test memastikan logika & keberadaan elemen, bukan keindahan.
- **Perubahan MERUSAK?** tidak ada pada data.

## 6. Rencana *(rinci di rencana implementasi terpisah)*

1. Tema & font (token, Outfit, tombol kartu tebal) + ganti emoji.
2. Botol: 5 bentuk (path), painter cairan bergelombang, animasi level.
3. Preferensi Beranda (homeSlots) + Profil lokal.
4. Beranda baru (botol, nama vertikal, ▷, titik) + navigasi dengan Semprot (tap/tekan lama, batalkan, sembunyi di luar Beranda).

## 7. Pengujian dan Verifikasi

- **Unit test:** slot Beranda (default & preferensi), bentuk botol (path tertutup, cairan di dalam badan), pemotongan nama vertikal, warna cairan per keluarga.
- **Widget test:** Beranda menampilkan nama & persentase; Semprot menambah log & Batalkan menghapusnya; ▷ berpindah; tombol Semprot tidak ada di tab lain; Preferensi & Profil menyimpan.
- **Tanpa build APK**; uji visual oleh pemohon di emulator.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| Arah desain (kertas & tinta, Outfit, warna di atas) | Setuju | 2026-11-14 |
| Botol dipilih per parfum saat memilih parfum Beranda | Ya (pemohon) | 2026-11-14 |
| Tombol Semprot hanya di Beranda | Ya (pemohon) | 2026-11-14 |
| Konten Beranda lama pindah ke bawah botol | Ya (pemohon) | 2026-11-14 |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** tema "kertas & tinta" + font Outfit (dibundel, OFL), tombol kartu tebal (`PressButton`), emoji diganti ikon/teks. Beranda baru: header profil + preferensi, botol beranimasi (5 bentuk, cairan bergelombang berwarna keluarga aroma, persentase), nama vertikal, tombol next + geser, penanda titik, konten lama di bawah. Navigasi bawah kustom dengan tombol Semprot di tengah (hanya di Beranda; tap = +1 semprot + Batalkan, tekan lama = sheet Semprot). Halaman Profil (nama, foto, "Masuk dengan Google" segera hadir, tautan Preferensi & Pengaturan) dan Preferensi Beranda (maks 3 parfum + bentuk botol).
- **Dibuat:** `lib/features/bottle/`, `lib/features/profile/`, `lib/features/home/domain/home_slots.dart`, `lib/features/home/ui/{home_hero,spray_action}.dart`, `lib/core/widgets/press_button.dart`, `assets/fonts/` (Outfit 500/600/700 + OFL.txt).
- **Diubah:** `app_tokens.dart`, `app_theme.dart`, `shell.dart`, `home_screen.dart`, `router.dart`, `settings_repository.dart`, `pubspec.yaml`, `try_item.dart` (+ pemakainya), `recap_cards.dart`, `recap_home_card.dart`, `today_card.dart`.
- **Keputusan agent:** menu Pengaturan tidak dipindah fisik — Profil menautkan ke layar Pengaturan yang sudah ada (perubahan kode lama lebih kecil).
- **Diverifikasi:** `flutter analyze` bersih. **Test tidak dijalankan & test baru tidak ditulis** (aturan pemohon); test lama yang kemungkinan perlu disesuaikan: `test/app/shell_test.dart` (navigasi bukan `NavigationBar` lagi), `test/features/try_list/try_screen_test.dart` (label `👍 Suka` → `Suka`), `test/features/recap/recap_screen_test.dart` (teks kartu beranda tanpa 🎉).
- **Iterasi lanjutan (diminta pemohon setelah persetujuan):**
  - Botol digambar ulang dengan kurva Bézier gaya garis: kaca dua lapis yang bening, atomizer emas, lantai dan pantulan. Bentuk botol sekarang 11 (Klasik, Bulat, Ramping, Flask, Permata, Torso, Persegi, Bahu lebar, Lonjong, Lebar, Apotek), dengan gaya tutup atomizer, balok, bening, cincin, dan sumbat. Isi tutup putih buram.
  - Palet diganti menjadi "kuning jingga & aubergine" (`#F5B53F`, berry `#A83466`), semua lolos kontras AA. Ikon menu bawah, tombol Semprot, dan tombol geser memakai PNG di `assets/icon/`.
  - Beranda:
    - halaman pertama pas satu layar (hero + kartu Rekap), dengan "Pakai apa hari ini?" di bawah lipatan
    - sapaan sesuai jam dan jumlah semprot hari ini
    - nama dan merek parfum mendatar di atas panggung (nama vertikal dihapus)
    - panggung lengkung berisi foto aroma (21 gambar `assets/scent/*.webp`) yang dipilih dari aroma utama, lalu keluarga aroma, dengan pilihan manual di Preferensi
    - teks perkiraan habis melengkung di sepanjang lengkung panggung
    - ruang kosong di bawah botol disisakan untuk info berikutnya
  - Preferensi Beranda:
    - 3 checkbox cepat dan dropdown pencarian koleksi
    - per parfum ada tombol Pilih botol (grid 4 kolom), Pilih warna (16 warna + Otomatis), Pilih latar, dan Simpan
    - menambah atau mengeluarkan parfum langsung tersimpan
  - Perbaikan bug: dialog Kalibrasi sisa dan Ubah nama tidak lagi crash saat Batal (controller tidak di-dispose di tengah animasi).
- **Diverifikasi:** pemohon menjalankan aplikasi dan menyesuaikan test hingga lulus (2026-11-16).

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-11-14
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tidak ada. Disetujui: aset font Outfit, menu Pengaturan pindah ke Profil.
