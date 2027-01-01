import 'dart:convert';

// BigInt agar hasilnya sama persis di VM (Android) dan di web (JS tidak punya int 64-bit).
final _fnvOffset = BigInt.parse('cbf29ce484222325', radix: 16);
final _fnvPrime = BigInt.from(0x100000001b3);
final _mask64 = (BigInt.one << 64) - BigInt.one;
// 47 bit: SQLite menyimpan nilai di bawah 2^48 dalam 6 byte, bukan 8, dan
// peluang tabrakan untuk 86 ribu parfum tetap di bawah 0,003%.
const _mask47 = 0x7FFFFFFFFFFF;

/// Nomor katalog yang diturunkan dari kunci pencarian (`foldForSearch` nama dan
/// merek), jadi sama di setiap pembangunan katalog dan data pengguna tidak
/// menunjuk parfum lain. FNV-1a 64-bit dipotong 47 bit.
int stableCatalogId(String searchKey) {
  var hash = _fnvOffset;
  for (final byte in utf8.encode(searchKey)) {
    hash = ((hash ^ BigInt.from(byte)) * _fnvPrime) & _mask64;
  }
  final id = (hash & BigInt.from(_mask47)).toInt();
  return id == 0 ? 1 : id;
}
