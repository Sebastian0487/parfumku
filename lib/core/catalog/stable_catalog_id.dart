import 'dart:convert';

const _fnvOffset = -3750763034362895579; // 0xcbf29ce484222325 as signed 64-bit
const _fnvPrime = 0x100000001b3;
// 47 bit: SQLite menyimpan nilai di bawah 2^48 dalam 6 byte, bukan 8, dan
// peluang tabrakan untuk 86 ribu parfum tetap di bawah 0,003%.
const _mask47 = 0x7FFFFFFFFFFF;

/// Nomor katalog yang diturunkan dari kunci pencarian (`foldForSearch` nama dan
/// merek), jadi sama di setiap pembangunan katalog dan data pengguna tidak
/// menunjuk parfum lain. FNV-1a 64-bit dipotong 47 bit.
// shortcut: bergantung pada int 64-bit VM (Android); hasilnya beda di web.
// Upgrade bila aplikasi dibawa ke web atau tabrakan nomor mulai terjadi.
int stableCatalogId(String searchKey) {
  var hash = _fnvOffset;
  for (final byte in utf8.encode(searchKey)) {
    hash = (hash ^ byte) * _fnvPrime;
  }
  final id = hash & _mask47;
  return id == 0 ? 1 : id;
}
