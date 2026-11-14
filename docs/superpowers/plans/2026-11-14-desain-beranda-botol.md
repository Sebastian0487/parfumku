# Desain baru — Beranda botol & navigasi Semprot Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Tampilan "kertas & tinta" di seluruh aplikasi, Beranda dengan botol beranimasi, tombol Semprot di navigasi (hanya di Beranda), Profil lokal, dan Preferensi Beranda.

**Architecture:** Token tema diganti nilainya (semua layar ikut lewat `ThemeData`). Botol = path vektor per bentuk + `CustomPainter` yang meng-clip cairan ke badan botol; level dianimasikan `TweenAnimationBuilder`, gelombang oleh `AnimationController` berulang. Slot Beranda & profil disimpan di tabel `settings` yang sudah ada. Logika murni (slot, bentuk, nama vertikal, warna cairan) terpisah dari widget.

**Spec:** `docs/product/changes/2026-11-14-desain-beranda-botol.md` (Status: Disetujui).

## Global Constraints

- Warna: kertas `#F8F5EC`, kertas-2 `#F1EDE1`, tinta `#1B1F27`, tinta-muted `#5D636D`, garis `#E3DDCC`, pir `#E8D33A` (tepi `#BBA21C`), biru `#2E64C9`, koral `#F2675E`, mint `#7BD9A1`. Tanpa gradien antar-aksen. Warna hanya dari `AppTokens`.
- Font **Outfit** 500/600/700 dibundel di `assets/fonts/` (tanpa paket baru). Label huruf biasa, bukan kapital berjarak.
- Tombol utama "kartu tebal": radius 16, tepi bawah 5 px → ditekan 1 px + turun 4 px.
- Tidak ada emoji sebagai ikon di `lib/`.
- `MediaQuery.disableAnimations` → cairan langsung ke level akhir, tanpa gelombang.
- Maks **3** slot Beranda; bentuk botol: `kotak`, `bulat`, `tabung`, `flask`, `oktagonal`; default `kotak`.
- Kunci settings: `profileName`, `profilePhotoPath`, `homeSlots` (JSON `[{"perfumeId":1,"shape":"kotak"}]`).
- Semprot: tap = +1 semprot pada botol aktif pertama parfum utama + snackbar "1 semprot tercatat" dengan aksi "Batalkan"; tekan lama = `showSprayCounterSheet`.
- **Tidak build APK.** Verifikasi = `flutter analyze` + `flutter test`.
- Commit diakhiri `Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>`.

## Review Focus

1. **Slot menunjuk parfum yang sudah dihapus / tak punya botol aktif** → slot dilewati; bila semua slot gugur → kembali ke default 3 teratas. Test di Task 3.
2. **`homeSlots` JSON rusak** → diperlakukan sebagai belum diatur, tidak crash. Test di Task 3.
3. **Sisa 0% dan 100%** → cairan tidak keluar dari badan botol, tanpa bagi-nol. Test di Task 2.
4. **Nama sangat panjang / satu kata panjang** → maks 2 kolom, sisanya "…". Test di Task 2.
5. **Koleksi kosong** → Beranda menampilkan ajakan, tombol Semprot nonaktif. Test di Task 4.

---

### Task 1: Tema, font, tombol kartu tebal, emoji → ikon

**Files:** Modify `lib/core/theme/app_tokens.dart`, `app_theme.dart`, `pubspec.yaml` (fonts), `lib/features/try_list/domain/try_item.dart` (`emoji` → `IconData icon`), pemakainya (`verdict_sheet.dart`, `try_list_tab.dart`), `recap_cards.dart`, `recap_home_card.dart`, `today_card.dart` · Create `assets/fonts/Outfit-{Medium,SemiBold,Bold}.ttf`, `lib/core/widgets/press_button.dart` · Test `test/core/widgets/press_button_test.dart`, `test/core/theme/no_emoji_test.dart`; sesuaikan test yang mencari teks ber-emoji.

**Interfaces (Produces):** `AppTokens.paper/paper2/ink/inkMuted/rule/pear/pearDeep/blue/coral/mint`; `PressButton({required Widget child, required VoidCallback? onPressed, VoidCallback? onLongPress, bool primary = true})`; `TryVerdict.icon`.

- [ ] **Step 1: Test gagal:** `no_emoji_test` memindai semua `lib/**/*.dart` (kecuali `*.g.dart`) terhadap rentang emoji (U+1F300–1FAFF, U+2600–27BF, U+2B50) → daftar kosong; `PressButton` memanggil `onPressed` saat ditap, `onLongPress` saat ditekan lama, dan tidak memanggil apa pun bila `onPressed == null`.
- [ ] **Step 2:** FAIL. **Step 3:** Unduh Outfit statis (repo font resmi Outfit; bila hanya variabel tersedia pakai satu file variabel dan catat di ledger); implementasi. **Step 4:** seluruh suite hijau. Commit `feat: paper-and-ink theme, Outfit font, press button`.

---

### Task 2: Botol — bentuk, cairan, nama vertikal

**Files:** Create `lib/features/bottle/domain/bottle_shape.dart`, `lib/features/bottle/domain/vertical_name.dart`, `lib/features/bottle/ui/bottle_painter.dart`, `lib/features/bottle/ui/animated_bottle.dart`, `lib/features/bottle/ui/vertical_name.dart` · Test `test/features/bottle/bottle_shape_test.dart`, `vertical_name_test.dart`, `animated_bottle_test.dart`

**Interfaces (Produces):**
- `enum BottleShape { kotak('Kotak klasik'), bulat('Bulat'), tabung('Tabung tinggi'), flask('Flask pipih'), oktagonal('Oktagonal'); static BottleShape fromName(String?) /* default kotak */ }`
- `class BottlePaths { final Path body; final Path neck; final Path cap; }`, `BottlePaths bottlePaths(BottleShape shape, Size size)`.
- `double liquidTop(Rect bodyBounds, double fraction)` — fraction di-clamp 0..1; 0 → `bottom`, 1 → `top`.
- `Color liquidColor(ScentFamily? family)` (warna keluarga dari `AppTokens`).
- `List<String> verticalNameColumns(String name, {int maxPerColumn = 12})` — maks 2 kolom; pecah di spasi bila bisa; kelebihan → akhiran `…`.
- `AnimatedBottle({required BottleShape shape, required double fraction, required Color color, double height = 320})` — menampilkan persentase bulat (`'75%'`).
- `VerticalName(String name)`.

- [ ] **Step 1: Test gagal:** tiap bentuk: `body` tidak kosong, bounds di dalam `size`, `neck` & `cap` berada di atas `body`; `liquidTop` untuk 0 / 0.5 / 1 / −1 / 2; `verticalNameColumns('Monaco Royale')` → `['Monaco', 'Royale']`, `('Sauvage')` → `['Sauvage']`, nama 40 huruf → 2 kolom dengan kolom kedua berakhiran `…`, kata tunggal 30 huruf → dipotong; `AnimatedBottle(fraction: 0.75)` menampilkan `75%`, `fraction: 0` menampilkan `0%`; dengan `disableAnimations` tidak ada animasi tertunda.
- [ ] **Step 2:** FAIL. **Step 3:** Implementasi (cairan: `canvas.clipPath(body)` lalu gelombang sinus di `liquidTop`; garis botol tinta 3 px). **Step 4:** PASS. Commit `feat: bottle shapes with animated liquid`.

---

### Task 3: Preferensi Beranda + Profil lokal

**Files:** Create `lib/features/home/domain/home_slots.dart`, `lib/features/profile/ui/profile_screen.dart`, `lib/features/profile/ui/home_prefs_screen.dart`, `lib/features/profile/ui/profile_providers.dart` · Modify `lib/features/settings/data/settings_repository.dart` (profil + slot), `lib/app/router.dart` (`/profil`, `/preferensi`; `/pengaturan` → Profil), hapus `settings_screen.dart` setelah isinya pindah · Test `test/features/home/home_slots_test.dart`, `test/features/profile/profile_screen_test.dart`, `home_prefs_screen_test.dart`

**Interfaces (Produces):**
- `class HomeSlot { final int perfumeId; final BottleShape shape; }`, `String encodeSlots(List<HomeSlot>)`, `List<HomeSlot>? decodeSlots(String? json)` (rusak/kosong → null).
- `class HomeEntry { final BottleSnapshot bottle; final BottleShape shape; }`
- `List<HomeEntry> resolveHomeEntries({required List<HomeSlot>? slots, required List<BottleSnapshot> bottles, required List<UsageEntryWithBottle> last30Days})` — tiap slot → botol aktif pertama parfum itu; slot gugur dilewati; hasil kosong/`slots == null` → 3 teratas `quickSprayOrder` (unik per parfum) bentuk `kotak`.
- `SettingsRepository`: `watchProfileName()` (default `'Pengguna'`), `setProfileName`, `watchProfilePhotoPath()`, `setProfilePhotoPath`, `watchHomeSlots()`, `setHomeSlots`.
- Provider: `profileNameProvider`, `profilePhotoProvider`, `homeSlotsProvider`, `homeEntriesProvider`.

- [ ] **Step 1: Test gagal:** Review Focus 1–2; encode→decode bolak-balik; default 3 teratas unik per parfum; Profil: ubah nama tersimpan, menu cadangan/asal merek/ambang terbengkalai ada, "Masuk dengan Google" nonaktif; Preferensi: pilih parfum + bentuk → `watchHomeSlots` berisi pilihan, parfum keempat ditolak.
- [ ] **Step 2:** FAIL. **Step 3:** Implementasi (foto: `FilePicker` → salin ke app support dir → simpan path; dibungkus try/catch). **Step 4:** seluruh suite hijau. Commit `feat: local profile and home preferences`.

---

### Task 4: Beranda baru + navigasi Semprot

**Files:** Modify `lib/features/home/ui/home_screen.dart` (hero di atas, konten lama di bawah), `lib/app/shell.dart` · Create `lib/features/home/ui/home_hero.dart`, `lib/features/home/ui/home_hero_controller.dart` (indeks parfum aktif), `lib/app/spray_nav_button.dart` · Test `test/features/home/home_hero_test.dart`, `test/app/shell_test.dart` (diperluas)

**Interfaces:** Consumes Task 1–3, `UsageRepository.logSprays/deleteLog`, `showSprayCounterSheet`. Produces `heroIndexProvider`, `currentHeroEntryProvider` (`HomeEntry?`), `HomeHero()`, `SprayNavButton()`.

- [ ] **Step 1: Test gagal** (DB in-memory): Beranda menampilkan nama profil, kolom nama vertikal parfum pertama, dan `100%`; tap tombol next → nama parfum kedua; tap Semprot → 1 log tercatat + snackbar `1 semprot tercatat`; tap `Batalkan` → log terhapus; tombol Semprot tidak ada setelah pindah ke tab Koleksi dan ada lagi di Beranda; koleksi kosong → teks `Tambah parfum pertama` dan Semprot nonaktif.
- [ ] **Step 2:** FAIL. **Step 3:** Implementasi (`PageView` 3 halaman + titik; ▷ = halaman berikut, berputar; getar `HapticFeedback.lightImpact`). **Step 4:** analyze bersih, seluruh suite hijau. Commit `feat: bottle home hero and spray nav button`.

---

### Task 5: Penutup

- [ ] Isi Bagian 9 PRD (Status `Dikerjakan`, uji visual oleh pemohon). `flutter test` hijau. Commit `docs: design refresh results`. **Tanpa build APK.**
