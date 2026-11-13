# api-contract.md

Kontrak komunikasi aplikasi Flutter ↔ backend: konvensi, inventaris endpoint, aturan perubahan, dan pengujian. Berlaku untuk backend apa pun (REST/Laravel, Supabase, Firebase Functions, dll) dan alat uji apa pun.

**Status:** `TEMPLATE` → ganti menjadi `TERISI · <tanggal> · commit <hash>` setelah dibuat.
**Asal data:** `<spesifikasi di repo (lokasi) | diturunkan dari kode klien>` · **Alat uji terdeteksi:** `<...>`

> **Aturan pakai (tetap ada setelah terisi)**
> 1. **Sumber kebenaran** adalah spesifikasi/kode backend, bukan dokumen ini. Bila berbeda, yang benar spesifikasi: perbaiki dokumen.
> 2. **Contract-first:** baca spesifikasi endpoint sebelum membuat model/service Flutter. Jangan menebak field, tipe, nullability, atau status code. Ambil **hanya endpoint yang relevan**.
> 3. **Jangan mengubah kontrak yang sudah dipakai aplikasi.** Hanya perubahan additive (Bagian 6); perubahan merusak = endpoint/versi baru.
> 4. Endpoint baru/diubah **wajib punya spesifikasi + test** sebelum dianggap selesai.
> 5. Jangan menguji operasi tulis ke produksi; tidak ada data nyata atau rahasia di spesifikasi, contoh, dan test.
> 6. Baca **sekali per sesi**, hanya saat tugas menyentuh endpoint/komunikasi data.

<!--
=====================================================================
INSTRUKSI PENGISIAN (untuk AI agent) — HAPUS BLOK INI SETELAH DOKUMEN TERISI
=====================================================================
Diisi OLEH AGENT dari analisis project. Jangan menebak.

SUMBER
- Spesifikasi: `openapi.*`, `swagger.*`, ekspor Postman (`*.postman_collection.json`), folder `bruno/`, ekspor Apidog.
- Backend di repo: `routes/api.php` + controller/resource (Laravel), `supabase/functions/`, `functions/` (Firebase).
- Kode Flutter (selalu): service/datasource/repository; pola `dio.get/post/put/delete`, `http.get/post`, `.from('`, `.rpc('`, `functions.invoke(`, `httpsCallable(`, `collection('`; interceptor (auth/refresh/error); pembungkus respons (`json['data']`, `fromJson`).
- Alat/uji: `integration_test/`, `test/` (mocktail, http_mock_adapter), folder koleksi uji, workflow CI.

LANGKAH
1. Gaya API + klien Flutter + lokasi spesifikasi -> Bagian 1.
2. Konvensi respons NYATA (sukses, error, validasi, paginasi, tanggal, header) dari spesifikasi atau dari kode parsing/interceptor -> Bagian 2. Salin bentuk yang benar-benar dipakai; jangan mengarang.
3. Autentikasi: mekanisme, penyimpanan token, penanganan 401 -> Bagian 3.
4. Inventaris endpoint: satu baris per endpoint (modul, metode+path/fungsi, tujuan, auth, dipakai di mana, status) -> Bagian 4. Supabase: tabel/view yang di-query, RPC, Edge Function. Firebase: fungsi callable/HTTPS dan koleksi yang diakses langsung.
5. Endpoint kritis (maks. ±10): yang dipakai banyak fitur/alur inti -> Bagian 5.
6. Daftar TIDAK SINKRON: dipanggil Flutter tetapi tak ada di spesifikasi, dan sebaliknya -> Bagian 9. Jangan memperbaikinya.
7. Alat uji & lapisan uji yang ada -> Bagian 8 (catat apa adanya).

ATURAN
- Bukti: tiap baris berasal dari berkas yang dibaca. Tidak yakin -> `?` + alasan. Tidak ada -> `? tidak ditemukan`.
- Dua sumber bertentangan -> tulis spesifikasi, tandai KONFLIK, masukkan Bagian 9.
- Spesifikasi tidak ada di repo -> isi "diturunkan dari kode klien" dan minta lokasi spesifikasi asli di Bagian 9.
- JANGAN membaca/menyalin: `.env`, token, kunci, kredensial, isi respons dengan data nyata. Base URL: catat LOKASI konfigurasinya, bukan nilai produksi.
- Inventaris hanya ringkasan satu baris; jangan menyalin skema penuh (rujuk lokasi spesifikasi).
- Jangan mengubah file selain dokumen ini. Hapus blok yang tidak relevan dan placeholder `<...>` tak terpakai.

SETELAH SELESAI
- Isi Status & Asal data, hapus blok ini, laporkan ke pengguna (maks. 8 baris), perbarui Status Bootstrap di AGENTS.md.
=====================================================================
-->

## 1. Ringkas

- **Gaya API:** `<REST JSON | Supabase (PostgREST+RPC+Edge Functions) | Firebase | GraphQL | ...>`
- **Klien Flutter:** `<dio | http | supabase_flutter | cloud_functions>` di `<path>` · **Versi API:** `<v1 | tanpa versi>`
- **Base URL per lingkungan:** dikonfigurasi di `<path/env>` (nilai tidak ditulis di sini)
- **Lokasi spesifikasi:** `<path/URL | tidak ada>` · **Alur pembaruan spesifikasi:** `<dari kode | spesifikasi dulu | ?>`

## 2. Konvensi Respons

| Hal | Konvensi proyek | Bukti |
|---|---|---|
| Format sukses | `<>` | `<berkas>` |
| Format error umum | `<>` | |
| Error validasi | `<status + struktur per field>` | |
| Paginasi | `<page/per_page | cursor | range>` + metadata `<>` | |
| Status code dipakai | `<>` | |
| Penamaan field | `<snake_case | camelCase>` | |
| Tanggal/waktu | `<format + zona>` | |
| Header penting | `<>` | |
| Idempotensi | `<ada (header) | tidak>` | |

## 3. Autentikasi dan Otorisasi

- **Mekanisme:** `<Bearer token | JWT Supabase | Firebase ID token | API key>` · **Penyimpanan token di klien:** `<secure storage | ?>`
- **Penanganan 401:** `<terpusat di interceptor (path) | per layar | ?>`
- **Peran dan hak:** `<peran → akses | ?>` · **Penegakan akses di server:** `<middleware/policy | RLS | Security Rules | ?>`
- Kunci/rahasia server (`service_role`, kunci admin) **tidak pernah** di aplikasi atau repo.

## 4. Inventaris Endpoint

| Modul | Metode & path / fungsi | Tujuan | Auth/peran | Dipakai di (Flutter) | Status |
|---|---|---|---|---|---|
| `<>` | `<>` | `<>` | `<>` | `<>` | `<Stabil/Baru/Deprecated>` |

> Status **Stabil** = dipakai aplikasi produksi → hanya additive.

## 5. Detail Endpoint Kritis

Format per endpoint (maks. ±10):

```
### <METODE /path> : <nama>
Tujuan: <satu baris>
Request: <param/query/body kunci; wajib/opsional; batas>
Sukses: <status + field kunci>
Error khusus: <status + kapan>
Aturan bisnis: <validasi/efek samping>
Spesifikasi: <lokasi>
```

## 6. Aturan Perubahan Kontrak

**Aman (additive):** endpoint baru; field **opsional** baru pada response; parameter **opsional** baru pada request; nilai enum baru **bila klien lama tahan nilai tak dikenal**.

**Merusak (dilarang tanpa persetujuan):** menghapus/mengganti nama path atau field; mengubah tipe, nullability, arti nilai; membuat field request baru **wajib**; mengubah status code atau format error; mengubah aturan akses.

**Bila tak terhindarkan:** (1) buat endpoint/versi baru (`/v2/...`, fungsi baru), pertahankan yang lama dan tandai **Deprecated** → (2) migrasikan klien; versi aplikasi lama yang beredar tetap harus berfungsi → (3) hapus yang lama **hanya setelah persetujuan** dan tak ada pemakai.

Setiap perubahan kontrak: spesifikasi → test → dokumen ini → DTO/service Flutter (hanya bila diminta; kode lama tetap jalan dengan endpoint lama).

## 7. Sisi Flutter: Pemanggilan API

- Satu klien terkonfigurasi (base URL per flavor, timeout, interceptor auth/log); log **hanya di debug**, tanpa token/data pribadi.
- Alur: `Repository → Datasource/Service → Klien`; widget tidak memanggil API langsung.
- Respons → **DTO** (parsing defensif: null, tipe campuran, enum tak dikenal) → entitas bila perlu.
- Error → `Failure`/state eksplisit: 401 terpusat, validasi ke field form, jaringan/timeout/5xx ramah + coba lagi.
- Operasi tulis tak boleh ganda: nonaktifkan tombol saat proses; kunci idempotensi bila API mendukung.
- Upload/download: progres, batas ukuran/tipe di klien (server tetap memvalidasi).

## 8. Pengujian API

Setiap endpoint teruji dari luar, seperti dipakai aplikasi. **Lapisan yang ada di proyek ini:** `<catat hasil deteksi: alat, lokasi koleksi, CI>`

| Lapisan | Tujuan | Contoh alat |
|---|---|---|
| Endpoint/skenario | Perilaku endpoint dan alur lintas endpoint terhadap `dev`/`staging` | Apidog, Postman/Newman, Bruno, skrip HTTP |
| Kontrak | Response cocok dengan spesifikasi | fitur kontrak alat uji, validasi OpenAPI |
| Sisi Flutter | DTO/repository/state terhadap respons yang dimock | `flutter test`, `mocktail`, mock klien HTTP |
| Akses (BaaS) | Aturan RLS/rules per peran | Supabase lokal + JWT per peran; Firebase Emulator Suite |

**Test case per endpoint (sesuai relevansi):** happy path · validasi (kosong/tipe salah/di luar batas → error per field) · autentikasi (tanpa/invalid token → 401) · otorisasi (peran tak berhak → 403; data orang lain tak terakses) · tidak ditemukan · duplikat/idempotensi · aturan bisnis · paginasi/filter · upload/download · tanggal/zona waktu · error server tak membocorkan detail internal.

**Assertion:** status code · skema response · nilai kunci · tak ada field sensitif bocor · waktu respons wajar · header penting. **Jangan hanya memeriksa status 200.**

**Praktik:** lingkungan `dev`/`staging` (produksi hanya read-only/smoke dengan izin) · akun uji per peran, data sintetis · login terpusat (token ke variabel) · suite smoke di tiap PR, regresi sebelum rilis (CLI alat uji di CI; salin perintah persis dari alat, jangan menebak) · rahasia di secret CI, bukan repo · **jangan menghapus/melonggarkan assertion agar test lulus**; test gagal karena kontrak berubah → jelaskan dan minta keputusan.

**Alur agent:** *endpoint baru* → kontrak → spesifikasi → backend → test ke `dev` → Flutter dari spesifikasi → verifikasi → perbarui dokumen ini. *Ubah endpoint berjalan* → additive atau merusak? → bila merusak, versi baru → spesifikasi+test → regresi. *Bug API* → test yang mereproduksi (gagal dulu) → perbaikan minimal → regresi hijau.

## 9. Perlu Dikonfirmasi

Daftar `?`, **KONFLIK**, dan **tidak sinkron** (di Flutter tapi tak ada di spesifikasi, atau sebaliknya). Hapus butir setelah dikonfirmasi dan diperbaiki di bagian terkait.

- `<butir: apa yang tidak pasti + temuan yang bersaing + berkas buktinya>`

## 10. Pemeliharaan

- Perbarui inventaris/konvensi saat ada endpoint/konvensi baru (satu baris, pada tugas yang sama).
- Terasa usang → minta "segarkan dokumen teknis": agent menganalisis ulang dan **hanya mengubah baris yang berbeda**.
