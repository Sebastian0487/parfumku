# PRD Perubahan: Versi web (PWA) di GitHub Pages

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2027-01-02-versi-web-github-pages.md` |
| **Tipe** | `Fitur baru` (target platform baru; perilaku Android tidak berubah) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2027-01-02 · **Prioritas:** sedang |
| **Status** | `Disetujui` (persetujuan lisan di percakapan: "iya kerjakan, pakai GitHub Pages saja") |
| **Ukuran (diisi agent)** | sedang-besar: lapisan data (katalog, database) dan 4 titik `dart:io` |

## 1. Ringkasan dan Alasan
- **Tujuan:** aplikasi bisa dibuka di Safari iPhone (lalu "Tambah ke Layar Utama") tanpa Mac/akun Apple Developer.
- **Hosting:** GitHub Pages lewat GitHub Actions (`.github/workflows/deploy-web.yml`).

## 2. Rincian
- **Database pengguna:** `WasmDatabase` + `IndexedDbFileSystem` di thread utama (tanpa web worker; error "Load failed" di iPhone mode layar utama, diduga dari worker) + `web/sqlite3.wasm` (sqlite3 3.5.2). Data tersimpan di IndexedDB browser.
- **Katalog (48 MB):** dimuat dari aset ke sqlite3 wasm dalam memori (`lib/core/catalog/catalog_platform_web.dart`); hanya baca.
- **Ide parfum:** di web dihitung di thread utama (tidak ada isolate); di Android tetap isolate.
- **Dibatasi di web:** foto profil, widget layar utama, cache ide dan cuaca antar-sesi (cuaca harus diaktifkan ulang tiap buka).
- **Berbagi gambar/cadangan:** `XFile.fromData` (tanpa file sementara) di web.

## 3. Di luar cakupan
Kompresi katalog, sinkron data Android↔web, notifikasi web, aplikasi iOS native.

## 4. Risiko
- Unduhan pertama ±48 MB; memori Safari untuk katalog dalam memori.
- Safari dapat menghapus data situs yang lama tidak dibuka (lebih aman bila ditambahkan ke layar utama).
- Belum diuji di perangkat: pengguna menguji sendiri.
