# TOKEN_EFFICIENCY.md

Aturan ini wajib dipatuhi AI agent agar kerja **hemat token, cepat, dan tidak berputar-putar**. Tujuannya satu: selesaikan tugas dengan membaca dan menulis sesedikit mungkin, tanpa mengorbankan ketepatan atau keselamatan kode lama.

> Aturan keselamatan proyek (`AGENT_CONTEXT.md`, skill Flutter) tetap menang atas dokumen ini. **Hemat token tidak boleh dijadikan alasan** untuk menebak, melewati verifikasi, atau mengubah kode yang tidak dipahami. Bila hemat bertentangan dengan benar, pilih benar.

---

## 1. Aturan Emas

1. **Baca sekali, ingat, jangan baca ulang.** Isi yang sudah dibaca di sesi ini dianggap diketahui.
2. **Cari dulu, baru baca.** Gunakan pencarian (grep/search) untuk menemukan lokasi tepat, lalu baca hanya bagian yang relevan.
3. **Baca sepotong, bukan seluruhnya.** Untuk file panjang, baca rentang baris yang dibutuhkan.
4. **Ubah sepotong, bukan menulis ulang.** Pakai edit/patch lokal, jangan menimpa seluruh file.
5. **Berhenti bila sudah cukup.** Jangan menjelajah "untuk jaga-jaga".
6. **Tanya lebih murah daripada menebak.** Satu pertanyaan singkat lebih hemat daripada membaca belasan file tanpa arah.
7. **Dokumen teknis adalah indeks.** Pakai sebagai pengganti penelusuran (bagian 2). Bila indeks bertentangan dengan kode, kode yang benar: perbaiki satu baris di dokumen.

---

## 2. Aturan Konteks (Agar Tidak Membaca Ulang)

### Dokumen aturan
- Baca `AGENTS.md`, `AGENT_CONTEXT.md`, skill yang relevan, dan dokumen ini **satu kali per sesi**, di awal. Jangan membukanya lagi kecuali pengguna meminta atau aturan tertentu memang dipertanyakan.
- Setelah membaca, jangan mengutip ulang isinya ke dalam balasan.
- Dokumen panjang dibaca **per bagian** sesuai tugas (mis. tugas rilis → bagian rilis saja), bila agent mendukung pembacaan sebagian.

### Dokumen teknis sebagai indeks
Gunakan dokumen berikut **sebelum** menelusuri kode, dan hanya yang relevan dengan tugas:

| Butuh tahu | Mulai dari |
|---|---|
| Stack, versi, perintah proyek | `AGENT_CONTEXT.md` Bagian 1 |
| Lokasi file/fitur, pola yang ditiru, zona rawan | `project-map.md` |
| Tabel/entitas, relasi, status, aturan akses | `data-model.md` |
| Endpoint, konvensi respons, auth | `api-contract.md` |
| Token, komponen, layar acuan | `design-system.md` |
| Istilah dan penamaan | `glossary.md` |
| Build, versi, rilis | `deployment.md` |

- Dokumen teknis **dibuat oleh agent** lewat bootstrap (`AGENTS.md`). Jangan mengisinya dengan tebakan; bila belum ada, deteksi dari kode secukupnya dan tawarkan bootstrap.
- Selesai mengubah struktur/skema/endpoint/token → perbarui **satu baris** terkait di dokumen, pada tugas yang sama.

### Catatan sesi
- Untuk tugas panjang, simpan ringkasan kerja di `docs/work/session-notes.md` (format ada di file itu): yang sudah dikerjakan, keputusan, file yang disentuh, sisa pekerjaan. Saat konteks mulai penuh atau sesi dilanjutkan, **baca catatan ini, bukan mengulang eksplorasi**.
- Catatan harus pendek: poin-poin, bukan salinan kode.

---

## 3. Aturan Membaca File

| Situasi | Lakukan | Jangan |
|---|---|---|
| Mencari di mana sesuatu didefinisikan/dipakai | Search nama class/fungsi/route | Membuka banyak file satu per satu |
| Butuh satu fungsi dalam file panjang | Baca rentang baris sekitar fungsi itu | Membaca seluruh file |
| Butuh pola/gaya | Baca **satu** contoh terdekat (lihat "Acuan Pola" di `project-map.md`) | Membaca semua fitur sejenis |
| Perlu tahu stack/pola/skema | Baca dokumen teknis yang relevan | Menebak atau memindai seluruh repo |
| File sudah dibaca di sesi ini | Pakai yang sudah diketahui | Membacanya lagi "untuk memastikan" |
| Perlu memastikan hasil edit | Baca rentang yang baru diubah, atau jalankan analisis | Membaca ulang seluruh file |
| Tidak yakin file mana | Tanya pengguna / lihat peta proyek | Menjelajah seluruh pohon folder |

**Batas eksplorasi:** bila setelah **±5 pembacaan file** lokasi atau penyebab belum ketemu, **berhenti**, rangkum temuan, dan tanya pengguna. Jangan terus menggali. (Pengecualian terkontrol saat bootstrap: bagian 8.)

### Abaikan folder dan file ini kecuali tugas memang menyangkut mereka
- Flutter/Dart: `build/`, `.dart_tool/`, `.fvm/`, `*.g.dart`, `*.freezed.dart`, `ios/Pods/`, `.gradle/`, `android/build/`, `pubspec.lock` (kecuali soal versi paket)
- Bila stack mencakup backend di repo: `vendor/`, `node_modules/`, `storage/`, `bootstrap/cache/`, `public/build/`, `composer.lock`, `supabase/.temp/` (kecuali soal versi paket)
- Umum: `.git/`, aset biner (gambar, font, PDF), file log, dan file hasil generate.
- **Berkas rahasia: jangan dibaca sama sekali**: `.env*`, `key.properties`, `*.jks`/`*.keystore`, `*.p12`/`*.mobileprovision`, kunci/token. Cukup catat lokasi dan namanya bila perlu.

Bila agent mendukungnya, atur juga *ignore/deny rules* di konfigurasi tool agar folder di atas tidak ikut terbaca.

---

## 4. Aturan Mencegah Berputar-putar

Agent **dilarang** terjebak dalam pola berikut:

- Membaca file yang sama berulang kali dalam satu tugas.
- Mencoba perbaikan yang sama (atau hampir sama) lebih dari dua kali.
- Menjalankan perintah yang sama berulang berharap hasil berbeda.
- Menjelajah folder tanpa hipotesis.

**Prosedur bila macet:**
1. **Berhenti** setelah 2 percobaan gagal pada hal yang sama.
2. Tulis singkat: apa yang sudah dicoba, apa hasilnya, dan hipotesis penyebab.
3. Ajukan **satu** pertanyaan atau dua opsi ke pengguna. Jangan lanjut menebak.

**Bila bug:** tarik hipotesis dari pesan error/stack trace dulu, lalu buka tepat file/baris yang disebut. Jangan membaca seluruh modul.

---

## 5. Aturan Menulis dan Mengedit

- **Edit lokal**: ubah hanya baris yang perlu. Jangan menampilkan atau menulis ulang file utuh bila yang berubah hanya sebagian.
- **File baru**: tulis **sekali, lengkap, benar**. Hindari menulis draf lalu menulis ulang berkali-kali.
- **Kumpulkan perubahan**: bila beberapa edit ke file yang sama, gabungkan dalam satu langkah bila memungkinkan.
- **Jangan menyalin ulang kode** yang sudah ada di balasan hanya untuk "menunjukkan". Rujuk dengan nama file dan fungsi.
- **Jangan memformat ulang** atau merapikan file lama yang tidak terkait tugas (juga demi keselamatan kode lama).
- **Pecah tugas besar** menjadi tahap kecil yang masing-masing selesai dan terverifikasi, bukan satu keluaran raksasa.

---

## 6. Aturan Menjalankan Perintah

Verifikasi **tertarget**, bukan menyeluruh, kecuali diminta atau sebelum penyerahan akhir. **Perintah proyek** (analisis, test, generate, jalankan) diambil dari `AGENT_CONTEXT.md` Bagian 1 atau `AGENTS.md`, bukan ditebak.

| Tujuan | Hemat | Boros (hindari di langkah tengah) |
|---|---|---|
| Analisis Dart | `flutter analyze lib/features/<fitur>` atau file yang diubah | `flutter analyze` seluruh proyek berulang |
| Format Dart | `dart format <file yang diubah>` | `dart format .` |
| Test Flutter | `flutter test test/features/<fitur>/<file>_test.dart` | `flutter test` seluruh suite berulang |
| Generate kode | `dart run build_runner build --delete-conflicting-outputs` **hanya bila anotasi berubah** | Menjalankannya tiap edit |
| Cek paket | `flutter pub add <paket>` lalu baca hasil | Membuka `pubspec.lock` penuh |
| Skema/tabel | Baca bagian entitas terkait di `data-model.md`, lalu migration/policy tabel itu saja | Membaca semua migration/skema |
| Endpoint | Baca baris endpoint di `api-contract.md`, lalu spesifikasi endpoint itu saja | Membaca seluruh spesifikasi |
| Backend di repo | Perintah tertarget per fitur/filter (mis. daftar rute dengan filter path, test dengan filter nama) | Menjalankan seluruh daftar/suite berulang |

- **Batasi keluaran perintah**: bila hasil panjang, ambil bagian relevan (mis. filter/`head`/`tail`) dan jangan menempelkan log penuh ke balasan.
- **Satu verifikasi penuh di akhir** (format + analyze + test relevan), bukan di setiap langkah.
- Jangan menjalankan ulang perintah yang sudah berhasil dan tidak ada perubahan relevan sejak itu.

---

## 7. Aturan Komunikasi (Keluaran Singkat)

- **Langsung ke inti.** Tanpa pembukaan basa-basi, tanpa mengulang pertanyaan pengguna, tanpa penutup panjang.
- **Rencana: maksimal beberapa baris.** Jangan menulis esai rencana sebelum bekerja.
- **Laporan akhir ringkas**: file dibuat, file diubah (+ alasan satu kalimat), perintah yang perlu dijalankan, asumsi/risiko, yang belum diverifikasi. Tanpa narasi proses.
- **Jangan menjelaskan hal yang tidak ditanya** (teori, alternatif panjang). Tawarkan dalam satu kalimat bila relevan.
- **Jangan mengulang** isi dokumen aturan, daftar checklist, atau kode yang sudah ditulis.
- Bila pengguna meminta penjelasan mendalam, barulah panjang.

---

## 8. Saat Bootstrap (Pembuatan Dokumen Teknis)

Pengecualian terkontrol atas batas eksplorasi, hanya selama bootstrap di `AGENTS.md`:

- Boleh menelusuri project lebih luas, tetapi tetap lewat **pencarian dan daftar folder**, bukan membaca isi penuh. File kecil (`pubspec.yaml`, `analysis_options.yaml`, `main.dart`) boleh dibaca utuh; untuk pola cukup **satu contoh** per jenis.
- **Satu dokumen per giliran**, laporan maksimal 8 baris, lalu satu pertanyaan konfirmasi.
- Bukti ringkas per isian (`nama (paket/berkas; jumlah pemakaian)`); tidak ada tebakan, tulis `?`.
- Berkas rahasia tidak dibaca (bagian 3). Tidak ada perubahan kode selama bootstrap.

---

## 9. Cara Pengguna Memberi Tugas agar Hemat

Agent boleh mengingatkan pengguna dengan sopan bila perintah kurang terarah. Tugas yang efisien menyebutkan:

- **Target jelas**: "tambah kolom X di halaman cuti" lebih hemat daripada "perbaiki aplikasi".
- **Lokasi bila tahu**: nama fitur/file/route terkait.
- **Cakupan**: apa yang **tidak** boleh disentuh.
- **Satu tugas per sesi/percakapan** bila memungkinkan; mulai sesi baru untuk topik berbeda dan bawa `docs/work/session-notes.md` bila perlu.

---

## 10. Checklist Hemat Token

Sebelum memulai:
- [ ] Dokumen aturan sudah dibaca sekali (tidak diulang)
- [ ] Dokumen teknis yang relevan dipakai untuk menemukan lokasi/skema/endpoint
- [ ] Sudah tahu file mana yang akan disentuh (bukan menjelajah)

Selama bekerja:
- [ ] Mencari dulu, baru membaca rentang yang relevan
- [ ] Tidak membaca ulang file yang sudah dibaca
- [ ] Edit lokal, bukan tulis ulang file
- [ ] Verifikasi tertarget, bukan seluruh proyek berulang
- [ ] Berhenti dan bertanya setelah 2 kali gagal atau ±5 pembacaan tanpa hasil

Saat menyerahkan:
- [ ] Satu verifikasi akhir (format + analyze + test relevan)
- [ ] Dokumen teknis yang terdampak diperbarui (satu baris)
- [ ] Laporan ringkas sesuai format
- [ ] Catatan sesi diperbarui bila tugas berlanjut

---

## 11. Pengecualian (Kapan Boleh "Boros")

Hemat tidak berlaku bila:
- Tugas menyentuh **keamanan, autentikasi, data sensitif, atau migrasi skema**: baca konteks yang dibutuhkan sampai paham.
- Perubahan berdampak lintas lapisan (mis. aplikasi, API, admin web, skema): periksa semua sisi yang terdampak.
- Pengguna **secara eksplisit** meminta tinjauan menyeluruh/audit.
- Pemahaman belum cukup untuk mengedit dengan aman. Lebih baik membaca satu file tambahan daripada merusak kode yang berjalan.
