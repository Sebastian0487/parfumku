# glossary.md

Glosarium istilah **khusus proyek ini**: bahasa domain, padanan penamaan lintas lapisan (UI, kode, database, route), dan istilah yang dilarang. Tujuannya satu: **satu istilah = satu makna = satu nama** di mana pun.

**Status:** `TEMPLATE` → ganti menjadi `TERISI · <tanggal> · commit <hash>` setelah dibuat.

> **Aturan pakai (tetap ada setelah terisi)**
> - Gunakan istilah persis seperti di sini untuk nama class, variabel, tabel, route, dan teks UI.
> - **Jangan** mencantumkan/menjelaskan istilah umum Flutter atau pemrograman (widget, state, API, dan sebagainya); itu memboroskan token.
> - Istilah domain baru yang belum tercantum → tambahkan satu baris pada tugas yang sama.
> - Penamaan **mengikuti yang sudah ada** di kode/skema; padanan di Bagian 2 adalah acuan nyata, bukan aturan baru.
> - Mengganti nama yang sudah dipakai di kode/DB/API **bukan** urusan glosarium: itu perubahan yang perlu persetujuan (lihat `AGENT_CONTEXT.md`).
> - Bila dokumen bertentangan dengan kode, kode yang benar. Baca **sekali per sesi**, hanya bagian yang relevan.

<!--
=====================================================================
INSTRUKSI PENGISIAN (untuk AI agent) — HAPUS BLOK INI SETELAH DOKUMEN TERISI
=====================================================================
Diisi OLEH AGENT dari kode. PENTING: definisi bisnis tidak boleh dikarang.

SUMBER
- Nama folder fitur, class model/entity/DTO, nama tabel/koleksi/kolom, nama route/endpoint, nilai enum/status, string UI (file l10n/ARB, atau teks literal `Text('...')` pada sampel layar), komentar dokumentasi (`///`), README.

LANGKAH
1. Kumpulkan kandidat istilah domain (maks. ±40, urut dari yang paling sering muncul di banyak lapisan). Abaikan istilah umum Flutter/pemrograman.
2. Definisi satu kalimat HANYA bila bisa disimpulkan dari kode/komentar/teks UI/README. Bila tidak -> tulis `? definisi diisi pemilik proyek`. Jangan menebak makna bisnis.
3. Padanan lintas lapisan (Bagian 2): isi dengan nama yang BENAR-BENAR ada (teks UI, class/file Dart, tabel/koleksi, route). Kosongkan sel bila tidak ada.
4. Konvensi penamaan yang terdeteksi (Bagian 2) dari pola nyata.
5. Status/enum domain (Bagian 3): nilai persis dari kode/skema + teks UI-nya.
6. Inkonsistensi: satu konsep dengan nama berbeda antar lapisan/modul (mis. UI "Cuti", tabel `leave`, class `Vacation`) atau dua istilah untuk hal yang sama -> catat di Bagian 4 sebagai KANDIDAT sinonim/pasangan ambigu. JANGAN memperbaiki atau mengganti nama apa pun.
7. Singkatan yang dipakai di kode/UI -> Bagian 5.

ATURAN
- Bukti: tiap entri berasal dari berkas yang dibaca. Tidak yakin -> `?`.
- "Istilah dilarang" dan "pasangan ambigu" bersifat KEPUTUSAN pemilik proyek: isi sebagai kandidat, tandai "konfirmasi".
- Jangan mengubah file selain dokumen ini. Hapus placeholder `<...>` yang tak terpakai.

SETELAH SELESAI
- Isi Status, hapus blok ini, laporkan (maks. 8 baris), perbarui Status Bootstrap di AGENTS.md.
=====================================================================
-->

## 1. Istilah Domain

| Istilah | Definisi (satu kalimat) | Catatan / batas makna |
|---|---|---|
| `<>` | `<atau: ? definisi diisi pemilik proyek>` | `<apa yang BUKAN istilah ini>` |

## 2. Padanan Penamaan Lintas Lapisan

| Istilah domain | Teks UI | Dart (class / file) | Database (tabel / koleksi) | Route / endpoint |
|---|---|---|---|---|
| `<>` | `<>` | `<>` | `<>` | `<>` |

**Konvensi terdeteksi**

| Elemen | Pola proyek |
|---|---|
| File Dart / Class / Variabel | `<snake_case / PascalCase / camelCase | ?>` |
| Tabel / kolom / koleksi | `<pola + contoh | ?>` |
| Route | `<pola | ?>` |
| Bahasa penamaan | `<Indonesia | Inggris | campuran per modul>` · bahasa UI `<>` |

## 3. Status dan Enum Domain

Nilai persis seperti tersimpan dan dipakai di kode. Jangan menambah atau mengganti nama tanpa persetujuan. (Rincian: `data-model.md`.)

| Konsep | Nilai tersimpan | Teks UI |
|---|---|---|
| `<>` | `<>` | `<>` |

## 4. Istilah Ambigu dan Dilarang

*Kandidat dari temuan agent; pemilik proyek mengonfirmasi.*

| Temuan | Bentuk | Catatan |
|---|---|---|
| `<mis. satu konsep, tiga nama: "cuti" (UI) / leave (tabel) / vacation (class)>` | `<sinonim | pasangan ambigu>` | `<istilah baku yang dipilih: ? konfirmasi>` |

## 5. Singkatan

| Singkatan | Kepanjangan | Dipakai di |
|---|---|---|
| `<>` | `<atau: ?>` | `<UI/kode/DB>` |

## 6. Perlu Dikonfirmasi

Daftar `?` dan **KONFLIK**. Hapus butir setelah dikonfirmasi dan diperbaiki di bagian terkait.

- `<butir>`

## 7. Pemeliharaan

- Tambahkan istilah **saat pertama kali dipakai**: definisi satu kalimat + padanan penamaan. Bila dua istilah ternyata sama, pilih satu dan catat yang lain di Bagian 4.
- Terasa usang → minta "segarkan dokumen teknis": agent menganalisis ulang dan **hanya mengubah baris yang berbeda**.
