# deployment.md

Panduan rilis dan deploy aplikasi Flutter: profil rilis proyek ini, versi, build, signing, distribusi, urutan deploy backend, dan pemulihan. Backend apa pun.

**Status:** `TEMPLATE` → ganti menjadi `TERISI · <tanggal> · commit <hash>` setelah dibuat.

> **Aturan pakai (tetap ada setelah terisi)**
> 1. **Agent menyiapkan, manusia merilis.** Jangan menjalankan `git push`, unggah ke Play Console/App Store Connect/App Distribution, deploy backend, atau publikasi lain **tanpa persetujuan eksplisit pada saat itu**.
> 2. **Rahasia tidak pernah masuk repo atau balasan:** keystore, `key.properties`, sertifikat/provisioning iOS, kunci server, token CI, `.env` produksi.
> 3. **Jangan mengubah nomor versi, application ID/bundle ID, atau konfigurasi signing** tanpa diminta. Mengubah ID = aplikasi berbeda di toko.
> 4. **Backend additive dulu, aplikasi kemudian** (Bagian 7); versi aplikasi lama yang beredar harus tetap berfungsi.
> 5. Perintah rilis diambil dari Bagian 1 atau konfigurasi proyek, bukan dari ingatan; tidak ada → tanya.
> 6. Baca **sekali per sesi**, hanya saat tugas menyangkut build rilis, versi, atau deploy.

<!--
=====================================================================
INSTRUKSI PENGISIAN (untuk AI agent) — HAPUS BLOK INI SETELAH DOKUMEN TERISI
=====================================================================
Hanya BAGIAN 1 (Profil Rilis) yang diisi agent; Bagian 2-9 adalah panduan tetap. Jangan menebak.

SUMBER
- Versi: `pubspec.yaml` (`version:`), `.fvmrc`/`.fvm/fvm_config.json`.
- Android: `android/app/build.gradle*` (applicationId, productFlavors, signingConfigs [nama saja], compileSdk/targetSdk/minSdk), `AndroidManifest.xml`.
- iOS: `ios/Runner.xcodeproj/project.pbxproj`, `*.xcconfig`, `ios/Runner.xcodeproj/xcshareddata/xcschemes/` (scheme), `ios/Runner/Info.plist`.
- Flavor/entry: `lib/main_*.dart`, folder `env/` (NAMA berkas saja).
- Distribusi/CI: `.github/workflows/`, `codemagic.yaml`, `bitrise.yml`, `fastlane/` (Fastfile, Appfile), `Makefile`, `scripts/`, `firebase.json`.
- Backend deploy: `supabase/config.toml`, `firebase.json`, skrip/CI deploy, `deploy.*`, README.

LANGKAH
1. Isi Profil Rilis (Bagian 1) dari temuan: ID aplikasi per flavor, flavor, entry, versi Flutter terkunci, versi aplikasi saat ini, jalur distribusi (dari CI/fastlane), CI + path workflow, cara deploy backend.
2. Perintah build NYATA yang ditemukan (skrip/CI/README) -> Bagian 3 "Perintah proyek ini". Tidak ada -> `? tidak ditemukan`; contoh umum di Bagian 3 tetap sebagai acuan, bukan fakta proyek.
3. Lokasi rahasia: catat LOKASI dan NAMA secret/variabel saja.
4. "Persyaratan toko" (API level, Xcode, formulir privasi) TIDAK diisi agent: berubah tiap tahun, diverifikasi pemilik proyek.

ATURAN
- DILARANG membaca/menyalin isi: `key.properties`, `*.jks`/`*.keystore`, `*.p12`/`*.mobileprovision`/`*.cer`, `.env*`, token/kunci di workflow. Hanya nama dan lokasi.
- Bukti: tiap nilai berasal dari berkas yang dibaca. Tidak yakin -> `?`. Tidak ada -> `? tidak ditemukan`.
- Dua sumber bertentangan (mis. versi di pubspec vs CI) -> tulis yang dipakai build rilis, tandai KONFLIK, masukkan Bagian 9.
- Jangan mengubah file selain dokumen ini. Jangan menjalankan build/deploy. Hapus placeholder `<...>` yang tak terpakai.

SETELAH SELESAI
- Isi Status, hapus blok ini, laporkan (maks. 8 baris), perbarui Status Bootstrap di AGENTS.md.
=====================================================================
-->

## 1. Profil Rilis

| Item | Nilai |
|---|---|
| Application ID (Android) | `<per flavor>` |
| Bundle ID (iOS) | `<per flavor>` |
| Flavor / environment | `<dev · staging · prod>` (konfigurasi: `<env/...>`) |
| Entry per flavor | `<lib/main_*.dart>` |
| Versi Flutter (terkunci) | `<>` |
| Versi aplikasi saat ini | `<x.y.z+build>` |
| Jalur distribusi | `<Play Store · App Store · App Distribution · TestFlight · APK langsung | ?>` |
| CI/CD | `<alat>` · workflow `<path>` |
| Deploy backend | `<REST/VPS · Supabase · Firebase>` · cara `<>` |
| Lokasi simbol debug | `<path | ?>` |
| Penanggung jawab rilis | `? diisi pemilik proyek` |

**Lokasi rahasia (bukan nilainya):** keystore `<lokasi>` · `key.properties` `<ignored git?>` · sertifikat iOS `<>` · secret CI `<nama-nama secret>`

## 2. Versi dan Penomoran

- `pubspec.yaml`: `version: MAJOR.MINOR.PATCH+BUILD`. Nama versi = semantic versioning (PATCH bug, MINOR fitur kompatibel, MAJOR perubahan besar).
- `BUILD` **selalu naik**, tak pernah dipakai ulang/diturunkan; toko menolak build number yang sudah dipakai.
- Agent menaikkan versi hanya bila diminta dan melaporkan nilai lama → baru. Tag git (`v1.4.0`) dibuat saat rilis, setelah build lulus.

## 3. Build

**Perintah proyek ini:** `<hasil temuan agent | ? tidak ditemukan>`

**Acuan umum (sesuaikan flavor, entry, file env):**

```bash
flutter build appbundle --release --flavor prod -t lib/main_prod.dart \
  --dart-define-from-file=env/prod.json \
  --obfuscate --split-debug-info=build/symbols

flutter build ipa --release --flavor prod -t lib/main_prod.dart \
  --dart-define-from-file=env/prod.json \
  --obfuscate --split-debug-info=build/symbols
```

- Rilis memakai `--obfuscate` + `--split-debug-info`; **simpan folder simbol per versi** (untuk membaca crash report).
- Build rilis dari versi Flutter terkunci dan commit bersih. Flavor `prod` tidak boleh menunjuk backend `dev`: periksa base URL/project ID sebelum build.
- `--split-per-abi` hanya untuk distribusi langsung, bukan Play Store.

## 4. Signing

- **Android:** keystore + `key.properties` (di-ignore git) atau variabel CI; disarankan **Play App Signing**. Kehilangan keystore tanpa Play App Signing = tak bisa memperbarui aplikasi: cadangkan di tempat aman.
- **iOS:** sertifikat distribusi + provisioning profile (otomatis lewat Xcode atau terkelola fastlane/CI). Jangan mengubah tim, bundle ID, atau capability tanpa diminta.
- Tak ada berkas signing di repo; di CI pakai secret terenkripsi; jangan mencetak rahasia ke log.

## 5. Checklist Pra-Rilis

**Kualitas:** commit bersih · `dart format --set-exit-if-changed .` dan `flutter analyze` bersih · `flutter test` lulus · alur kritis (`integration_test`) lulus · suite uji API (smoke/regresi) hijau · diuji di perangkat fisik (mode release/profile).
**Konfigurasi:** flavor/base URL/project ID sesuai target · versi dan build number naik benar · tak ada log debug/kredensial uji/fitur uji aktif · ikon, nama, splash sesuai flavor produksi.
**Persyaratan toko (diverifikasi pemilik proyek; berubah tiap tahun):** target API level Android dan dukungan halaman memori 16 KB pada plugin native · SDK/Xcode dan minimum OS iOS serta UIScene · izin yang diminta semuanya dipakai dan dijelaskan · formulir privasi (Data Safety / App Privacy) dan kebijakan privasi sesuai data yang dikumpulkan · changelog, tangkapan layar, deskripsi.
**Backend:** migrasi/perubahan sudah di-deploy dan **kompatibel dengan versi aplikasi lama** · aturan akses (RLS/rules/otorisasi) fitur baru terpasang dan diuji.

## 6. Distribusi Bertahap

Urutan aman: **internal → uji terbatas → produksi bertahap**.

| Tahap | Alat | Tujuan |
|---|---|---|
| Internal | Play internal testing · TestFlight internal · App Distribution | Tim memeriksa build nyata |
| Uji terbatas | Play closed/open testing · TestFlight eksternal | Pengguna terpilih menguji |
| Produksi bertahap | Play staged rollout · rilis bertahap App Store | Naikkan persentase sambil memantau |

Mulai produksi pada persentase kecil, pantau crash/metrik, lalu naikkan. APK langsung hanya untuk uji internal, sertakan checksum dan versi.

## 7. Urutan Deploy dan Kompatibilitas

Aplikasi di perangkat **tidak otomatis ikut diperbarui**; versi lama bisa beredar berminggu-minggu.

1. **Deploy backend/skema additive dulu** (tabel/kolom/endpoint baru, field opsional). Jangan menghapus/mengubah yang dipakai versi lama.
2. **Rilis aplikasi baru** yang memakai struktur baru.
3. **Hapus struktur lama hanya setelah** versi aplikasi lama tak lagi dipakai (dengan persetujuan).
4. Perubahan merusak → endpoint/versi baru berdampingan (`api-contract.md`, `data-model.md`).
5. Sediakan **force update** (versi minimum lewat flag backend/remote config) untuk kasus darurat, dan **feature flag** untuk fitur berisiko.

| Backend | Yang diperhatikan |
|---|---|
| **REST (VPS/Laravel dll)** | Kode → migrasi DB → segarkan cache/antrean sesuai kebutuhan; cadangkan DB sebelum migrasi; mode pemeliharaan singkat bila perlu. |
| **Supabase** | Terapkan migration ke proyek target; periksa RLS tabel baru; deploy Edge Functions; pastikan URL/kunci sesuai lingkungan. |
| **Firebase** | Deploy Rules dan Functions terpisah dari aplikasi; uji dengan emulator; konfigurasi per flavor. |

## 8. Pasca-Rilis, Pemulihan, dan CI

**Pantau 24-72 jam pertama:** laju crash, ANR, error API, keluhan pengguna, metrik kunci.

**Bila ada masalah:** hentikan peningkatan rollout bertahap · binary terpasang **tak bisa ditarik**; pulihkan lewat (a) mematikan feature flag, (b) memperbaiki backend bila akarnya di sana, (c) hotfix, (d) force update bila kritis (code push seperti Shorebird hanya bila proyek memakainya, untuk perubahan Dart, sesuai kebijakan toko) · **hotfix:** cabang dari tag rilis → perbaikan minimal → analyze/test relevan/regresi API → naikkan PATCH dan BUILD → rilis bertahap · catat insiden (apa, kapan, penyebab, pencegahan).

**CI/CD (bila dipakai):** format → analisis → test per push/PR. Rilis (tag/tombol manual): checkout → Flutter terkunci → `pub get` → generate kode bila perlu → test → build → unggah artefak + simbol → distribusi internal. Rahasia dari secret CI; build rilis dipicu dengan persetujuan, bukan tiap commit.

## 9. Perlu Dikonfirmasi

Daftar `?` dan **KONFLIK**. Hapus butir setelah dikonfirmasi dan diperbaiki di bagian terkait.

- `<butir: apa yang tidak pasti + temuan yang bersaing + berkas buktinya>`

## 10. Anti-Pola dan Pemeliharaan

**Anti-pola:** publikasi/push/deploy tanpa persetujuan · commit keystore/`key.properties`/sertifikat/`.env` produksi · mengubah ID aplikasi atau memakai ulang build number · rilis dari working tree kotor atau Flutter berbeda-beda · build `prod` ke backend `dev` · menghapus kolom/endpoint lama saat versi lama masih beredar · rilis 100% sekaligus tanpa pemantauan · tak menyimpan simbol debug.

**Pemeliharaan:** perbarui Bagian 1 saat flavor, ID, jalur distribusi, atau CI berubah; catat rilis terakhir (`<versi · tanggal · jalur>`); terasa usang → minta "segarkan dokumen teknis" (agent hanya mengubah baris yang berbeda).
