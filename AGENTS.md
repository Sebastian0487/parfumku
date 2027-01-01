# AGENTS.md (Flutter Universal)

Pintu masuk untuk AI agent. Berisi dua hal: **(1) Bootstrap satu kali**, saat agent membuat sendiri dokumen teknis dengan menganalisis project; **(2) Urutan baca normal** untuk sesi-sesi sesudahnya.

> **Cara pakai:** salin ke root proyek, isi **Nama/tujuan** dan biarkan **Status Bootstrap** apa adanya (semua `BELUM`). Dokumen teknis lain (`PROJECT_MAP.md`, `data-model.md`, dan seterusnya) cukup berupa template kosong; **jangan diisi manual**, agent yang membuatnya.

## Proyek

- **Nama / tujuan:** 

## Aturan Inti (rinci di `AGENT_CONTEXT.md`)

1. Tetap dalam konteks tugas; jangan memperluas cakupan.
2. Jangan hapus atau ubah kode, skema, atau kontrak data yang sudah berjalan, kecuali untuk bug yang diminta. Utamakan file/tabel/endpoint **baru**.
3. Selaras dengan pola, penamaan, dan desain yang sudah ada.
4. Satu file satu tanggung jawab; komentar minimal.
5. **Jangan menebak.** Setiap fakta tentang proyek harus berasal dari file yang dibaca; bila tidak ada, tulis `? tidak ditemukan`, jangan mengisi asumsi.
6. Ragu pada hal berdampak besar → tanya dulu.

---

## Status Bootstrap

Agent memperbarui tabel ini setelah tiap dokumen selesai. **Bila semua baris `SELESAI`, lewati seluruh bagian "Bootstrap Satu Kali" dan langsung ke "Urutan Baca Normal".**

| # | Dokumen | Berisi | Status | Tanggal |
|---|---|---|---|---|
| 1 | `AGENT_CONTEXT.md` Bagian 1 (Profil Proyek) | stack, mode, backend, perintah | BELUM | |
| 2 | `docs/architecture/project-map.md` | peta lokasi file | BELUM | |
| 3 | `docs/architecture/data-model.md` | skema/entitas/relasi/status | BELUM | |
| 4 | `docs/api/api-contract.md` | konvensi dan inventaris endpoint | BELUM | |
| 5 | `docs/design/design-system.md` | token, komponen, layar acuan | BELUM | |
| 6 | `docs/product/glossary.md` | istilah domain dan penamaan | BELUM | |
| 7 | `docs/ops/deployment.md` | profil rilis dan build | BELUM | |

Urutan di atas disengaja: profil dulu (menentukan cara membaca project), lalu peta, data, API, desain, glosarium (butuh nama dari semuanya), dan rilis.

Dokumen **niat/keputusan** tidak dibuat otomatis karena butuh keputusan manusia: `docs/product/prd.md`, `docs/architecture/decisions.md`. Setelah bootstrap, tawarkan sekali: *"Mau saya buatkan draf PRD/keputusan dari kode untuk Anda koreksi?"*

---

## Bootstrap Satu Kali

### Kapan berjalan
Bila ada baris `BELUM`, **tawarkan memulai bootstrap (satu kalimat) sebelum mengerjakan tugas lain**. Bila pengguna menunda atau menolak: kerjakan tugasnya dengan mendeteksi dari kode, dan **jangan menawarkan lagi di sesi yang sama**.

### Langkah A: baca aturan (berurutan, sebelum menulis apa pun)
1. `AGENTS.md` ini, **sampai habis**.
2. `AGENT_CONTEXT.md`.
3. `docs/agent/token-efficiency.md`.

Baru setelah ketiganya dibaca, mulai Langkah B.

### Langkah B: bangun dokumen satu per satu, sesuai urutan tabel
Untuk **tiap dokumen yang `BELUM`**:

1. **Buka dokumen target** (template). Ikuti **Bagian 0** di dokumen itu sebagai pedoman; pengguna **tidak** perlu menempel prompt, agent menjalankannya sendiri.
2. **Analisis sumbernya** (tabel "Sumber analisis" di bawah). Pakai **pencarian dan daftar folder**, bukan membaca isi penuh. File kecil (`pubspec.yaml`, `analysis_options.yaml`, `main.dart`) boleh dibaca utuh; untuk pola, cukup **satu contoh** per jenis.
3. **Isi dokumen di tempat**, mengikuti struktur template: hapus blok yang tidak relevan (mis. adapter backend lain) dan placeholder `<...>` yang tidak terpakai.
4. **Sertakan bukti** untuk nilai penting dalam tanda kurung: `BLoC (flutter_bloc di pubspec.yaml; dipakai di 34 file)`.
5. Perbarui baris **Terakhir diverifikasi** (tanggal dan commit) di dokumen itu.
6. **Laporkan ke pengguna, maksimal 8 baris:** apa yang ditemukan, daftar `?` dan **KONFLIK** yang perlu dikonfirmasi, hal yang tidak konsisten.
7. **Perbarui Status Bootstrap** (baris itu → `SELESAI`, isi tanggal).
8. **Tanya satu pertanyaan:** *"`<dokumen>` selesai. Lanjut membuat `<dokumen berikutnya>`? (ya / lewati / lanjut semua / berhenti)"*
   - `lanjut semua` → kerjakan sisanya berurutan tanpa bertanya lagi, lapor di akhir.
   - `lewati` → tinggalkan `BELUM`, lanjut berikutnya. `berhenti` → hentikan; tawarkan melanjutkan sekali di sesi berikutnya.

Selama bootstrap, agent **hanya mengubah dokumen target dan tabel Status**. Tidak ada perubahan kode.

### Prinsip anti-tebak
- **Paket di `pubspec.yaml` belum tentu dipakai.** Verifikasi dengan mencari impornya di `lib/` dan hitung pemakaiannya.
- **Dua solusi sejenis ada** (mis. `get` dan `flutter_bloc`): tulis yang **dominan**, catat yang lain, tandai **KONFLIK**, lalu tanyakan. Jangan memilih sendiri.
- **Tidak ditemukan** → `? tidak ditemukan`. **Tidak yakin** → `?` plus alasan. Tidak pernah diisi asumsi.
- Bila skema/kontrak backend **tidak ada di repo ini**, turunkan dari DTO/model Dart dan pemanggilan API, tandai *"diturunkan dari sisi klien"*, dan minta lokasi sumber aslinya.
- Template dokumen target **tidak ada** → beri tahu pengguna; jangan mengarang struktur.

### Petunjuk deteksi (verifikasi dengan pencarian impor)

| Hal | Cari di | Indikasi |
|---|---|---|
| Versi Flutter/Dart | `.fvmrc`, `.fvm/fvm_config.json`, `pubspec.yaml` (`environment`), `flutter --version` | versi terkunci |
| State management | `pubspec.yaml` | `flutter_bloc`/`bloc` → BLoC/Cubit · `flutter_riverpod`/`riverpod`/`hooks_riverpod` → Riverpod · `provider` → Provider · `get` → GetX · `mobx` → MobX · `stacked` → Stacked · tanpa paket → `setState`/`ValueNotifier` |
| Router | `pubspec.yaml`, kode | `go_router` · `auto_route` · `beamer` · `get` (GetPage) · `Navigator`/`onGenerateRoute` bawaan |
| Klien/Backend | `pubspec.yaml`, folder | `dio`/`http`/`chopper`/`retrofit` → REST · `supabase_flutter` → Supabase · `firebase_core` + `cloud_firestore`/`firebase_auth` → Firebase · `graphql_flutter` → GraphQL |
| Skema backend di repo | folder | `supabase/migrations` · `database/migrations` (Laravel) · `firestore.rules` · definisi `drift` |
| Penyimpanan lokal | `pubspec.yaml` | `drift` · `sqflite` · `hive` · `isar` · `objectbox` · `shared_preferences` · `flutter_secure_storage` |
| Pola model | `pubspec.yaml`, kode | `freezed` · `json_serializable` · `built_value` · `dart_mappable` · manual (`fromJson`) |
| DI | `pubspec.yaml` | `get_it`/`injectable` · atau provider dari state management |
| Platform | folder | `android/` · `ios/` · `web/` · `windows/` · `macos/` · `linux/` |
| Flavor/env | Gradle, scheme iOS, folder | `productFlavors` · scheme Xcode · folder `env/` |
| Mode | repo | ada riwayat rilis/tag/CI rilis → `BERJALAN`; repo hampir kosong → `BARU` |

### Sumber analisis per dokumen

| # | Dokumen | Sumber |
|---|---|---|
| 1 | Profil Proyek | `pubspec.yaml`, file versi SDK, `analysis_options.yaml`, `main*.dart`, README/skrip/CI (perintah) |
| 2 | project-map | pohon `lib/` (2-3 tingkat), file router/tema/klien/bootstrap, daftar folder fitur, tes |
| 3 | data-model | migration/skema/rules/definisi tabel; model/DTO/entitas Dart; enum/status di kode |
| 4 | api-contract | spesifikasi bila ada; service/datasource Flutter; routes/controller bila backend ada di repo |
| 5 | design-system | berkas tema, konstanta desain, widget bersama, beberapa layar representatif |
| 6 | glossary | nama folder fitur, class/model, tabel, route, enum, string UI (l10n/ARB) |
| 7 | deployment | konfigurasi Gradle/Xcode, flavor, `pubspec.yaml` (`version`), workflow CI, skrip build |

**Pengecualian terkontrol:** pada bootstrap, batas eksplorasi di `token-efficiency.md` dilonggarkan untuk menelusuri project, tetapi tetap lewat **pencarian dan daftar folder**, bukan membaca isi penuh.

### Setelah semua baris `SELESAI`
1. Ringkas laporan akhir (dokumen jadi, total `?`/KONFLIK yang masih terbuka).
2. Tawarkan draf `prd.md` dan `decisions.md` (lihat atas).
3. **Dengan persetujuan pengguna**, ganti seluruh bagian "Status Bootstrap" dan "Bootstrap Satu Kali" di file ini dengan satu baris: `Bootstrap selesai <tanggal>. Untuk menyegarkan dokumen teknis, minta: "segarkan dokumen teknis".` Ini menghemat token di setiap sesi berikutnya.

### Penyegaran (bila diminta)
Saat pengguna meminta "segarkan dokumen teknis" (atau menyebut dokumen tertentu): analisis ulang sumbernya, **ubah hanya baris yang berbeda**, lalu laporkan perubahannya. Ini bukan bootstrap ulang penuh.

---

## Urutan Baca Normal (setelah bootstrap selesai)

### A. Awal sesi (berurutan, sekali saja)
1. `AGENT_CONTEXT.md`
2. `docs/agent/token-efficiency.md`
3. `docs/architecture/project-map.md`

### B. Sesuai jenis tugas (baca hanya yang relevan)

| Jenis tugas | Dokumen |
|---|---|
| Kode Flutter pada proyek berjalan | `docs/agent/skill-flutter-existing.md` |
| Proyek/modul Flutter baru dari nol | `docs/agent/skill-flutter-new.md` |
| Skema/tabel/koleksi, query, relasi, RLS/rules | `docs/architecture/data-model.md` |
| Endpoint, kontrak API, testing API | `docs/api/api-contract.md` |
| Mengerjakan perubahan (fitur baru, desain, bug, refaktor) | PRD perubahan: `docs/product/changes/<tanggal>-<slug>.md` (template: `prd-template.md`). **Kode baru hanya ditulis setelah Status = Disetujui.** |
| Gambaran produk / alur bisnis keseluruhan | `docs/product/prd.md` |
| Istilah domain, penamaan | `docs/product/glossary.md` |
| Tampilan / komponen UI | `docs/design/design-system.md` |
| Deploy / rilis | `docs/ops/deployment.md` |
| Melanjutkan tugas tertunda | `docs/work/session-notes.md` |

### C. Aturan membaca
- Tugas lintas area: baca dokumen **tiap area yang disentuh**, bukan semuanya.
- Dokumen yang sudah dibaca di sesi ini **tidak dibaca ulang**; baca per bagian yang relevan bila memungkinkan.
- Dokumen yang dibutuhkan **tidak ada**: lanjutkan dengan mendeteksi dari kode (satu contoh terdekat). Tanyakan hanya bila keputusannya berdampak besar.
- Bila dokumen bertentangan: **instruksi pengguna → `AGENT_CONTEXT.md` → dokumen khusus tugas → pola kode yang ada**. Bila dokumen teknis bertentangan dengan kode, **kode yang benar**: perbaiki dokumennya (satu baris).

## Alur Kerja

1. Baca dokumen sesuai Urutan Baca; **cari dulu, lalu baca bagian yang relevan**.
2. Sebutkan **dokumen yang dibaca** dan **rencana singkat** (file baru, file lama yang disentuh + alasan) sebelum menulis kode.
3. Kerjakan: file baru terpisah diutamakan; sentuh kode lama seminimal mungkin.
4. Verifikasi **tertarget** (format, analisis, test relevan; jalankan bila bisa).
5. Perbarui dokumen teknis yang terdampak (satu baris, pada tugas yang sama).
6. Lapor ringkas: dibuat, diubah (+alasan), perintah yang perlu dijalankan, asumsi/risiko, yang belum terverifikasi.

## Perintah Penting

Diisi agent pada bootstrap langkah 1 (dari README/skrip/CI); koreksi bila perlu.

- **Analisis:** `flutter analyze` · **Test:** `flutter test` · **Generate kode:** `dart run build_runner build --delete-conflicting-outputs` · **Jalankan:** `flutter run`
- **Backend/DB:** offline (drift/SQLite), kecuali fitur opsional cuaca (`lib/features/weather/`) yang memanggil Open-Meteo; katalog: `dart run tool/build_catalog.dart "tool/data/raw/fra_perfumes.csv" "tool/data/raw/Parfume Lokal Indonesian.csv"` · **Build:** `flutter build apk --release` · **Web (GitHub Pages, otomatis saat push ke `main`):** `flutter build web --release --base-href "/<nama-repo>/"` (`.github/workflows/deploy-web.yml`)

## Catatan

- Path mengikuti struktur `docs/`; sesuaikan bila lokasi dokumen di repo berbeda.
- Jaga file ini pendek. Detail ditaruh di dokumen terkait.
