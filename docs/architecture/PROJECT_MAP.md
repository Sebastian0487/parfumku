# PROJECT_MAP.md

Peta lokasi proyek: **ke mana agent harus pergi**, bukan penjelasan kode. Hanya path dan satu baris keterangan.

**Status:** `TEMPLATE` → ganti menjadi `TERISI · <tanggal> · commit <hash>` setelah dibuat.

> **Aturan pakai (tetap ada setelah terisi)**
> - Gunakan peta ini untuk menemukan lokasi **sebelum** mencari/menjelajah. Baca **sekali per sesi**.
> - Path di peta tidak ada/salah → cari yang benar, lalu **perbaiki satu baris** di peta. Jangan menebak.
> - Fitur/fondasi baru yang dibuat → tambahkan satu baris pada tugas yang sama.
> - Jaga ±120 baris: hanya path dan keterangan satu baris; tanpa kode.
> - Bila peta bertentangan dengan kode, **kode yang benar**.

<!--
=====================================================================
INSTRUKSI PENGISIAN (untuk AI agent) — HAPUS BLOK INI SETELAH DOKUMEN TERISI
=====================================================================
Dokumen ini diisi OLEH AGENT dengan menganalisis project, bukan oleh manusia.
Jangan menebak. Semua isi harus berasal dari file/hasil pencarian yang nyata.

LANGKAH
1. Daftar struktur folder 2-3 tingkat (lib/, test/, dan folder akar penting). Jangan membaca isi file panjang.
2. Titik masuk: cari `main*.dart`, `runApp(`.
3. Fondasi, cari dengan kata kunci lalu catat path file temuannya:
   - Root app/tema: `MaterialApp`, `CupertinoApp`, `GetMaterialApp`, `.router(`, `ThemeData(`, `ColorScheme`, `ThemeExtension`
   - Router: `GoRouter`, `AutoRoute`, `onGenerateRoute`, `GetPage`, `Routes`
   - Klien backend: `Dio(`, `http.Client`, `Supabase.initialize`, `Firebase.initializeApp`
   - State/DI: `BlocProvider`, `ProviderScope`, `ChangeNotifierProvider`, `GetIt`, `Get.put`
   - Error/Result: `Failure`, `Result`, `Either`; Localization: folder `l10n`, berkas `.arb`
   - Konfigurasi/env/flavor: folder `env/`, `flavor`, `dart-define`
4. Daftar fitur: tiap folder di `lib/features/` (atau modul setara). Per fitur catat: halaman utama, state, repository/sumber data, tabel/endpoint (cukup dari nama file dan impor), folder test.
5. Backend & data: isi HANYA blok yang sesuai (REST / Supabase / Firebase / Lokal), hapus blok lain.
6. Acuan pola: pilih fitur teladan untuk tiap jenis (daftar, form, detail, state, repository+DTO, test). Kriteria: paling konsisten dengan fitur lain, strukturnya lengkap, dan paling banyak dijadikan pola. Tandai "dipilih agent; tinjau".
7. Zona hati-hati: file generate (`*.g.dart`, `*.freezed.dart`, berkas berheader "GENERATED"/"DO NOT EDIT"), konfigurasi native (`android/`, `ios/`), auth/keamanan, migration/skema.
8. Perintah: dari README, skrip, `Makefile`, workflow CI, `pubspec.yaml` (scripts). Catat yang ditemukan saja.

ATURAN
- Bukti: path yang dicantumkan harus sudah diverifikasi ada. Tidak yakin → tulis `?` + alasan. Tidak ada → `? tidak ditemukan`.
- Dua kemungkinan yang bersaing (mis. dua router) → tulis yang dominan, tandai KONFLIK, masukkan ke Bagian 8.
- Stack dan versi TIDAK ditulis di sini: rujuk `AGENT_CONTEXT.md` Bagian 1 (hindari duplikasi).
- Jangan membaca `.env`, kunci, atau berkas rahasia; cukup catat lokasi/namanya.
- Jangan menyalin kode. Jangan mengubah file selain dokumen ini.
- Hapus blok backend yang tidak relevan dan semua placeholder `<...>` yang tidak terpakai.

SETELAH SELESAI
- Isi baris **Status** di atas, hapus blok instruksi ini, laporkan ke pengguna (maks. 8 baris), dan perbarui Status Bootstrap di AGENTS.md.
=====================================================================
-->

## 1. Ringkas

Stack, versi, state management, router, dan backend: lihat `AGENT_CONTEXT.md` Bagian 1.

- **Struktur:** `<feature-first | layer-first | campuran>` · folder utama: `<lib/, test/, ...>`
- **Jumlah fitur:** `<n>` · **Monorepo/multi-paket:** `<ya (lokasi) | tidak>`
- **Platform dengan folder native:** `<android, ios, web, ...>`

## 2. Titik Masuk dan Fondasi

| Hal | Path | Keterangan |
|---|---|---|
| Entry point | `<lib/main*.dart>` | `<per flavor bila ada>` |
| Bootstrap/inisialisasi | `<>` | `<error handler, DI, init backend>` |
| Root app | `<>` | `<MaterialApp, tema, l10n>` |
| Tema / design token | `<>` | |
| Router | `<>` | `<daftar route, guard>` |
| Klien backend | `<>` | `<HTTP / Supabase / Firebase>` |
| Error / Result / Failure | `<>` | |
| Localization | `<>` | |
| Konfigurasi / env / flavor | `<>` | |
| Komponen UI bersama | `<>` | |
| Penyimpanan lokal / secure | `<>` | |

## 3. Peta Fitur

| Fitur | Folder | Halaman utama | State | Repository / sumber data | Data (tabel/endpoint/koleksi) | Test |
|---|---|---|---|---|---|---|
| `<>` | `<>` | `<>` | `<>` | `<>` | `<>` | `<>` |

## 4. Backend dan Data (hanya blok yang sesuai)

**REST (Laravel dll)**
- Spesifikasi/kontrak: `<lokasi>` · Konfigurasi base URL: `<path>` · Interceptor/auth: `<path>`

**Supabase**
- Migration: `<supabase/migrations/>` · Edge Functions: `<supabase/functions/>`
- Inisialisasi klien: `<path>` · Kebijakan RLS: `<lokasi>`

**Firebase**
- Rules: `<berkas>` · Functions: `<path>` · Konfigurasi per flavor: `<path>`

**Lokal saja**
- Definisi skema dan migrasi: `<path>`

Rincian: `data-model.md` (skema) dan `api-contract.md` (endpoint).

## 5. Acuan Pola

Tiru ini; jangan menebak gaya. *Dipilih agent; pemilik proyek meninjau.*

| Jenis | Fitur teladan | File |
|---|---|---|
| Halaman daftar | `<>` | `<>` |
| Halaman form | `<>` | `<>` |
| Halaman detail | `<>` | `<>` |
| State / notifier | `<>` | `<>` |
| Repository + DTO | `<>` | `<>` |
| Test (unit/widget) | `<>` | `<>` |

## 6. Zona Hati-hati

Jangan diubah tanpa alasan kuat atau persetujuan:

- **File generate:** `<pola + lokasi>`. Ubah lewat generator, bukan manual.
- **Konfigurasi native:** `<path yang ditemukan>`
- **Auth dan keamanan:** `<path>`
- **Skema/kontrak yang sudah dipakai:** `<path>` (hanya additive)
- **Lainnya:** `<path + alasan singkat>`

## 7. Perintah

- Analisis: `<>` · Test: `<>` · Generate kode: `<>` · Jalankan: `<>`
- Build rilis: `<>` · Migrasi DB/backend: `<>`

## 8. Perlu Dikonfirmasi

Daftar `?` dan **KONFLIK** untuk diputuskan pemilik proyek. Hapus butir setelah dikonfirmasi dan nilainya diperbaiki di bagian terkait.

- `<butir: apa yang tidak pasti + temuan yang bersaing + file buktinya>`

## 9. Pemeliharaan

- Perbarui saat ada fitur/fondasi baru, folder dipindah, atau path berubah (satu baris, pada tugas yang sama).
- Peta terasa usang (banyak perubahan struktur) → minta "segarkan dokumen teknis": agent menganalisis ulang dan **hanya mengubah baris yang berbeda**.
