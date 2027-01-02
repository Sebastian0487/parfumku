# PRD Perubahan: Dekan dan sampel

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2027-01-02-dekan-dan-sampel.md` |
| **Tipe** | `Fitur baru` + `Perubahan skema` (kolom baru `kind`, migrasi v4 → v5) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2027-01-02 · **Prioritas:** sedang |
| **Status** | `Disetujui` (persetujuan lisan: "setuju, PRD disetujui, lanjut kerjakan") |
| **Ukuran (diisi agent)** | besar: 1 kolom DB + migrasi, ±12 berkas lama disentuh, ±4 berkas baru, tes |

## 1. Ringkasan dan Alasan
- **Tujuan:** pengguna bisa mencatat **dekan** (botol kecil isi ulang dari botol orang lain) dan **sampel** (vial/tester), lalu memakainya seperti botol biasa, tanpa merusak angka keuangan dan jumlah koleksi, dan dibantu memutuskan **apakah layak dibeli botol penuhnya**.
- **Masalah sekarang:** semua botol dianggap botol penuh. Sampel 2 ml yang dicatat sebagai botol akan ikut dihitung di jumlah koleksi, di biaya per pakai, dan di kartu "botol menumpuk", padahal sifatnya sementara dan tujuannya menguji aroma.

## 2. Rincian

**Data**
- Tabel `Bottles` dapat kolom baru `kind` (teks, bawaan `full`): `full` (botol penuh) · `decant` (dekan) · `sample` (sampel). Enum Dart `BottleKind` dengan `fromName` yang jatuh ke `full` bila nilai tak dikenal (pola sama dengan `BottleStatus`).
- Migrasi skema 4 → 5: `if (from < 5) await m.addColumn(bottles, bottles.kind);`. Semua botol lama otomatis `full`. `schemaVersion` menjadi 5.
- `BottleSnapshot` dapat field `kind` dan getter `isFull` / `isSmall` (dekan atau sampel). `CollectionRepository.addBottle` menerima `kind` (bawaan `full`); `_snapshot` mengisinya.
- Kode drift yang dihasilkan (`app_database.g.dart`) harus dibuat ulang setelah skema berubah: `dart run build_runner build --delete-conflicting-outputs`. Ini **pembangkitan kode**, bukan build APK/tes/run, dan perlu untuk fitur ini. Agen menjalankannya sekali, tanpa menjalankan aplikasi atau tes.

**Cadangan (backup)**
- Ekspor otomatis ikut membawa `kind` (lewat `BottleRow.toJson`).
- Impor cadangan lama (tanpa `kind` pada baris botol) tetap berhasil: baris dari cadangan versi < 5 diberi `kind: "full"` sebelum `BottleRow.fromJson`. Cadangan v5 yang diimpor di aplikasi lama tetap ditolak oleh pemeriksaan `version > schemaVersion` yang sudah ada.

**Tambah parfum / botol** (`bottle_form.dart`, `add_perfume_screen.dart`)
- Pemilih jenis di bagian atas formulir botol: *Botol penuh* (bawaan) · *Dekan* · *Sampel*.
- Untuk dekan/sampel: pilihan cepat ukuran **1 / 2 / 5 / 10 ml** (tetap bisa mengetik manual); harga dan toko tetap opsional; isi awal = ukuran (sama seperti botol baru).

**Koleksi dan detail**
- Lencana kecil "Sampel" / "Dekan" di kartu koleksi dan di kepala halaman detail. Botol penuh tanpa lencana.
- Chip filter baru **"Sampel & dekan"** di Koleksi (bersama filter yang sudah ada).
- "Jumlah botol"/ringkasan koleksi menghitung **botol penuh saja**; sampel/dekan disebut terpisah ("+ 3 sampel").

**Hari ini, widget, beranda** (keputusan 1: ikut)
- Sampel/dekan aktif tetap menjadi kandidat `pickForToday`, `quickSprayOrder`, dan widget. `pickForToday` menambah **bonus skor** untuk sampel/dekan yang sisanya sedikit (makin sedikit sisa, makin tinggi, batas atas tetap agar tidak mengalahkan semua botol lain), dengan alasan mis. "Sampel tinggal 40%, habiskan dulu".
- Pengingat harian memakai `pickForToday`, jadi otomatis ikut.
- Kartu "Keseimbangan" (`BalanceCard`) dan "Botol lama" (`IdleBottleCard`) menghitung **botol penuh saja** agar sampel kecil tidak dianggap menumpuk atau menganggur.

**Keuangan** (keputusan 2: dipisah)
- `summarize` dan `costPerUse` hanya menghitung **botol penuh**; total belanja/bulanan tidak bercampur.
- Bagian baru di layar Keuangan: baris **"Sampel & dekan"** (jumlah, total pengeluaran untuk sampel bila berharga, harga per ml). Tidak ada "biaya per pakai" untuk sampel.

**Kartu keputusan beli** (keputusan 3: otomatis)
- Muncul di beranda dan di detail bila sampel/dekan **sisa ≤ 25% atau habis** dan belum diputuskan.
- Pilihan: **Suka / Biasa / Tidak suka** (memakai `TryVerdict` like/meh/dislike di `TryItems`, dengan `catalogId` parfum; catatan opsional) dan **"Beli botol penuh"** (membuka formulir tambah botol yang sudah terisi parfum itu, jenis *Botol penuh*, dan menandai `boughtAt` di daftar coba).
- Bila harga katalog (`priceIdr` dan `sizeMl`) diketahui: tampil perbandingan harga per ml sampel vs botol penuh.
- Sampel yang sudah punya putusan tidak memunculkan kartu lagi; sampel tanpa `catalogId` (parfum manual) tetap bisa diputuskan, disimpan lewat cara yang sama bila mungkin, jika tidak tanpa tautan daftar coba (dicatat di hasil implementasi).

**Berkas baru (perkiraan)**
`lib/features/collection/domain/bottle_kind.dart`, `lib/features/collection/ui/kind_badge.dart`, `lib/features/try_list/ui/sample_decision_card.dart`, `test/features/collection/bottle_kind_test.dart`.

**Berkas lama yang disentuh (perkiraan)**
`lib/core/db/app_database.dart` (+ hasil generate `.g.dart`), `collection_models.dart`, `collection_repository.dart`, `backup_service.dart`, `bottle_form.dart`, `add_perfume_screen.dart`, `collection_screen.dart`, `perfume_detail_screen.dart`, `today_picker.dart`, `home_screen.dart`, `insights_providers.dart` (keseimbangan/botol lama), `finance_summary.dart` / `finance_providers.dart` / `finance_screen.dart` / `cost_per_use.dart`, tes yang sudah ada (migrasi, backup, today picker).

## 3. Di luar cakupan
Melacak beberapa sampel dari parfum yang sama sebagai satu kelompok, mencatat asal dekan (dari siapa/toko mana), meminjamkan botol, mengubah sampel menjadi botol penuh secara otomatis (pengguna menambah botol penuh sendiri lewat tombol "Beli botol penuh"), kategori harga sampel otomatis dari katalog.

## 4. Risiko
- **Migrasi dan cadangan.** Salah migrasi berarti data lama terdampak. Mitigasi: kolom bawaan `full`, migrasi hanya menambah kolom, tes migrasi dan tes impor cadangan lama ditambah (ditulis, tidak dijalankan agen).
- **Banyak tempat memakai `isActive`/`status` (±26 pemakaian).** Tiap tempat dipilah: yang menghitung "koleksi" atau uang memakai `isFull`; yang menyangkut pemakaian harian (pemilihan hari ini, widget, semprot) tetap mencakup semua jenis. Ada risiko satu tempat terlewat; dicek dengan pencarian sistematis dan dilaporkan.
- **Pembangkitan kode drift** mengubah `app_database.g.dart` besar-besaran; itu normal, bukan perubahan manual.
- **Tidak ada build/run/test oleh agen.** Tampilan dan alur diuji pengguna lewat langkah di bawah; yang dijalankan agen hanya `build_runner` (kode) dan `flutter analyze`.
- Sampel tanpa `catalogId` (parfum ditambah manual) tidak punya tautan ke daftar coba; cara menyimpan putusannya diputuskan saat implementasi dan dilaporkan.

## 5. Hasil implementasi
- Semua butir bagian 2 dikerjakan. `build_runner` dijalankan sekali (kode drift dibuat ulang, skema v5) dan `flutter analyze`: tidak ada masalah. Tes ditulis tetapi **tidak dijalankan agen**.
- Selisih dari rencana:
  - Sampel/dekan **tidak punya tombol "Jual"**; penjualan tetap tercatat utuh bila ada (tidak disaring).
  - Kartu keputusan hanya untuk sampel/dekan yang parfumnya punya nomor katalog (dipilih dari katalog). Parfum yang ditambah manual tidak punya tautan ke daftar Coba, jadi kartu tidak muncul untuknya.
  - Tombol "Beli botol penuh" membuka lembar tambah botol untuk parfum yang sama (tidak membuat parfum ganda), lalu menyimpan putusan *Suka* dan menandai "sudah dibeli" di daftar Coba.
  - Rekap: "botol dibeli" dan "habis" kini hanya menghitung botol penuh.
  - Kartu Keseimbangan, Botol lama, dan "Hampir habis" hanya menghitung botol penuh; DNA Aroma tetap memasukkan sampel (mewakili selera).
- Berkas baru: `bottle_kind` (enum ada di `collection_models.dart`), `kind_badge.dart`, `add_bottle_sheet.dart`, `small_bottles_section.dart`, `sample_decision.dart`, `sample_decision_card.dart`, `test/features/collection/bottle_kind_test.dart`.
- Tes lama disesuaikan: `migration_test.dart` (simulasi DB lama kini menghapus kolom `kind` dulu, plus tes v4 → v5) dan helper `test/helpers/snapshots.dart` (+`kind`).

## 6. Langkah uji manual
1. Perbarui aplikasi di atas data lama: semua botol lama tetap ada, tanpa lencana; Keuangan dan beranda sama seperti sebelumnya.
2. Tambah parfum → jenis **Sampel**, ukuran 2 ml → muncul di Koleksi dengan lencana "Sampel"; filter "Sampel & dekan" hanya menampilkan sampel/dekan.
3. Jumlah koleksi tidak bertambah; Keuangan tidak memasukkan sampel ke total dan biaya per pakai; baris "Sampel & dekan" tampil.
4. Semprotkan sampel sampai sisa ≤ 25%: kartu keputusan muncul di beranda dan detail; pilih Suka → kartu hilang dan putusan tercatat di daftar coba; pilih "Beli botol penuh" → formulir terbuka berisi parfum itu.
5. Sampel dengan sisa sedikit muncul sebagai "Hari ini" dengan alasan "habiskan dulu"; pengingat harian dan widget ikut.
6. Ekspor cadangan, hapus data, impor: jenis botol terbawa. Impor cadangan lama (sebelum fitur ini): berhasil, semua botol menjadi botol penuh.
7. Web: sama seperti di atas.
