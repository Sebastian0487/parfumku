# data-model.md

Ringkasan model data proyek: entitas, relasi, status, dan aturan aksesnya, supaya agent **tidak perlu membaca seluruh migration/skema** setiap kali. Berlaku untuk backend apa pun.

**Status:** `TEMPLATE` → ganti menjadi `TERISI · <tanggal> · commit <hash>` setelah dibuat.
**Asal data:** `<skema asli di repo | diturunkan dari sisi klien (DTO + panggilan API)>`

> **Aturan pakai (tetap ada setelah terisi)**
> - **Sumber kebenaran tetap skema/kode asli.** Dokumen ini ringkasan navigasi; bila berbeda, **skema yang benar**, perbaiki dokumen.
> - Baca sebelum menyentuh data/skema; baca skema asli **hanya** untuk entitas yang dikerjakan. Baca **sekali per sesi**.
> - Jangan menebak nama tabel/kolom/tipe/nullability.
> - Perubahan skema **additive saja** (Bagian 8). Entitas/kolom baru → tambahkan ke dokumen ini pada tugas yang sama.
> - Tidak ada **data nyata atau rahasia** di dokumen ini.

<!--
=====================================================================
INSTRUKSI PENGISIAN (untuk AI agent) — HAPUS BLOK INI SETELAH DOKUMEN TERISI
=====================================================================
Dokumen ini diisi OLEH AGENT dengan menganalisis skema dan kode. Jangan menebak.

SUMBER (pakai yang ada di repo; pencarian dulu, jangan membaca isi penuh)
- Laravel/SQL: `database/migrations/` (Schema::create, foreignId, references, enum), `app/Models/` ($fillable, $casts, hasMany/belongsTo/belongsToMany).
- Supabase: `supabase/migrations/*.sql` (CREATE TABLE, CREATE TYPE ... AS ENUM, FOREIGN KEY/REFERENCES, ENABLE ROW LEVEL SECURITY, CREATE POLICY).
- Firebase: `firestore.rules`, pemakaian `collection('`/`doc('` di kode Dart.
- Lokal: kelas turunan `Table` (drift), string `CREATE TABLE` (sqflite), `@HiveType`, `@collection` (Isar), `@Entity` (ObjectBox).
- Sisi klien (selalu): model/DTO/entitas Dart (`fromJson`/`toJson`), `enum` Dart, pemanggilan API di service/datasource.
- Skema backend TIDAK ada di repo ini → turunkan dari DTO + panggilan API, isi "Asal data: diturunkan dari sisi klien", batasi isi ke yang terlihat dari klien, dan tambahkan butir di Bagian 10: minta lokasi skema asli.

LANGKAH
1. Daftar semua tabel/koleksi/entitas (nama saja) -> isi Bagian 2.
2. Relasi: dari FOREIGN KEY/references/belongsTo/hasMany -> Bagian 3 (sertakan aturan hapus bila ada).
3. Entitas inti (maks. ±10): pilih yang paling banyak direferensikan FK dan/atau dipakai banyak fitur/repository -> Bagian 4.
4. Enum/status: nilai PERSIS seperti di skema/kode (huruf besar/kecil, bahasa) -> Bagian 5.
5. Akses: ringkas RLS/rules/otorisasi API per entitas; isi hanya blok backend yang sesuai -> Bagian 6.
6. Pemetaan Dart: entitas -> DTO + file -> Bagian 7.
7. Data sensitif: tandai KANDIDAT berdasarkan NAMA kolom saja, mis. nik, ktp, npwp, passport, email, phone/telp/hp, alamat/address, lahir/birth, gaji/salary, password, token, secret, otp, diagnosa/medis/kesehatan -> Bagian 9, labeli "kandidat, konfirmasi".

ATURAN
- Bukti: tiap entitas/kolom berasal dari berkas yang dibaca. Tidak yakin -> `?` + alasan. Tidak ada -> `? tidak ditemukan`.
- Ada dua sumber yang bertentangan (mis. skema vs DTO berbeda) -> tulis skema asli, catat selisih, tandai KONFLIK, masukkan ke Bagian 10.
- JANGAN membaca atau menyalin: isi `.env`, kunci/rahasia, dump data (INSERT), isi seeder/baris data nyata. Hanya struktur skema dan nama.
- Kolom: hanya kolom kunci (PK/FK, status, tanggal penting, kolom sensitif), bukan semua kolom.
- Jangan mengubah file selain dokumen ini. Hapus blok backend yang tidak relevan dan semua placeholder `<...>` yang tak terpakai.

SETELAH SELESAI
- Isi Status dan Asal data di atas, hapus blok instruksi ini, laporkan ke pengguna (maks. 8 baris), perbarui Status Bootstrap di AGENTS.md.
=====================================================================
-->

## 1. Ringkas

- **Backend/DB:** `<REST+MySQL/Postgres | Supabase (Postgres) | Firestore | Drift/SQLite | ...>`
- **Tipe ID:** `<uuid | bigint auto-increment | string>` · **Timestamp:** `<UTC; created_at/updated_at | ...>`
- **Konvensi penamaan (terdeteksi):** tabel `<pola + contoh>` · kolom `<pola>` · FK `<pola>`
- **Soft delete:** `<ya (kolom ...) | tidak>` · **Pemisah pemilik/tenant:** `<kolom, mis. user_id | tidak ada>`
- **Lokasi skema asli:** `<path | tidak ada di repo>`

## 2. Daftar Entitas

| Entitas (tabel/koleksi) | Tujuan | Kunci | Kolom penting | Sensitif? |
|---|---|---|---|---|
| `<>` | `<satu baris>` | PK `<>` · FK `<>` | `<>` | `<ya (kandidat) | tidak>` |

## 3. Relasi

Satu baris per relasi: `A (1) — (N) B via kolom_fk` · hapus: `<cascade | restrict | set null | ?>`

- `<>`

## 4. Detail Entitas Inti

Hanya entitas inti (maks. ±10). Format per entitas:

```
### <nama_entitas>
Tujuan: <satu baris>
Kolom: id (<tipe>, PK) · <kolom> (<tipe>, wajib/opsional, default) · ...
Unik/Index: <>
Aturan bisnis tertanam di data: <validasi, batas, perhitungan>
Akses: <siapa boleh baca/tulis (ringkas)>
Dipakai di: <fitur/halaman/endpoint>
```

## 5. Enum dan Status

Nilai **persis** seperti tersimpan dan dipakai di kode. Jangan menambah atau mengganti nama nilai yang sudah ada.

| Enum/Status | Nilai | Ditemukan di | Dipakai di | Transisi yang sah |
|---|---|---|---|---|
| `<>` | `<a, b, c>` | `<berkas>` | `<entitas.kolom>` | `<a → b → c | ?>` |

## 6. Akses dan Keamanan Data (hanya blok yang sesuai)

- **Supabase:** RLS per tabel (aktif/tidak) dan ringkasan kebijakan per entitas (SELECT/INSERT/UPDATE/DELETE: siapa) + lokasi berkas. Storage bucket dan policy. Kunci `service_role` tidak pernah di aplikasi.
- **Firebase:** ringkasan Security Rules per koleksi + lokasi berkas.
- **REST (Laravel dll):** otorisasi di API (policy/gate/middleware per peran). Aplikasi tidak mengakses DB langsung.
- **Lokal:** data sensitif di secure storage/terenkripsi; kebijakan hapus saat logout.
- **Peran dan hak:** `<peran → hak ringkas | ?>`

## 7. Pemetaan ke Dart

| Entitas | DTO/Model Dart | File | Catatan pemetaan |
|---|---|---|---|
| `<>` | `<>` | `<>` | `<nullability, enum, tanggal>` |

- Nullability Dart **mengikuti** skema (opsional → nullable); parsing defensif.
- Enum Dart memetakan nilai string persis dari Bagian 5; nilai tak dikenal ditangani (jangan crash).
- Tanggal UTC/ISO 8601; konversi ke zona lokal hanya di lapisan tampilan.
- DTO (bentuk data backend) terpisah dari entitas UI bila bentuknya berbeda.

## 8. Aturan Perubahan Skema

Berlaku untuk entitas yang sudah dipakai produksi.

**Boleh (additive):** tabel/koleksi baru; kolom baru **opsional atau berdefault**; index baru; nilai enum baru **bila kode lama tahan nilai tak dikenal**.

**Dilarang tanpa persetujuan:** menghapus/mengganti nama tabel/kolom; mengubah tipe, nullability, constraint; mengubah arti nilai enum; mengedit migration lama yang sudah dijalankan; mengubah kebijakan akses yang ada.

**Perubahan merusak → bertahap:** (1) tambah struktur baru berdampingan → (2) migrasikan data dan pemakai → (3) hapus yang lama **hanya setelah persetujuan** dan tak ada pemakai tersisa (termasuk versi aplikasi lama yang beredar).

**Checklist:** migration tertelusur (+rollback bila bisa) · fitur baru → tabel baru, bukan menumpang di tabel lain · penamaan/tipe ID/timestamp sesuai Bagian 1 · index untuk kolom yang dicari/di-join · kebijakan akses ditulis dan diuji · dampak ke DTO/query/versi lama dicek · dokumen ini dan `PROJECT_MAP.md` diperbarui.

## 9. Data Sensitif dan Retensi

| Data | Lokasi (entitas.kolom) | Status | Perlindungan | Retensi/hapus |
|---|---|---|---|---|
| `<jenis>` | `<>` | `<kandidat, konfirmasi | dikonfirmasi>` | `<?>` | `<?>` |

- Data pribadi tidak boleh masuk log, contoh, test, atau dokumen ini; gunakan data sintetis.
- Patuhi regulasi pelindungan data pribadi setempat (mis. UU PDP di Indonesia).

## 10. Perlu Dikonfirmasi

Daftar `?`, **KONFLIK**, dan permintaan lokasi skema asli (bila "diturunkan dari klien"). Hapus butir setelah dikonfirmasi dan nilainya diperbaiki di bagian terkait.

- `<butir: apa yang tidak pasti + temuan yang bersaing + berkas buktinya>`

## 11. Pemeliharaan

- Perbarui saat ada entitas/kolom/enum baru (satu baris, pada tugas yang sama).
- Terasa usang → minta "segarkan dokumen teknis": agent menganalisis ulang dan **hanya mengubah baris yang berbeda**.
- Entitas baru: salin ke Bagian 4 → `Tujuan · Kolom · Relasi · Unik/Index · Enum · Akses · Dampak ke Dart · Migrasi`.
