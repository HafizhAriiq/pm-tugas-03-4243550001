// Tugas Rutin 3 - Kalkulator IP Semester (Console)
// Nama : Hafizh Ariiq
// NIM  : 4243550001

import 'dart:io';

/// Data satu mata kuliah.
typedef MataKuliah = ({String nama, int sks, String nilai});

void main() {
  final data = <MataKuliah>[];
  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.\n');

  // Input diulang sampai nama mata kuliah dikosongkan.
  var nama = baca('Nama MK');
  while (nama.isNotEmpty) {
    try {
      final sks = validasiSks(baca('SKS'));
      final nilai = validasiNilai(baca('Nilai'));
      data.add((nama: nama, sks: sks, nilai: nilai));
    } on FormatException catch (e) {
      // Data yang salah diabaikan, program tetap berjalan.
      print('Data diabaikan: ${e.message}');
    }
    nama = baca('Nama MK');
  }

  if (data.isEmpty) {
    print('Tidak ada data mata kuliah.');
    return;
  }

  final jawaban = baca('Urutkan dari nilai tertinggi? (y/n)');
  cetakKhs(data, urutkan: jawaban.toLowerCase() == 'y');
  cetakRingkasan(data);
}

/// Menampilkan label lalu membaca satu baris dari keyboard.
String baca(String label) {
  stdout.write('${label.padRight(8)}: ');
  return (stdin.readLineSync() ?? '').trim();
}

/// Mengubah teks menjadi SKS. Melempar [FormatException] bila bukan 1-6.
int validasiSks(String teks) {
  final sks = int.tryParse(teks);
  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$teks".');
  }
  return sks;
}

/// Mengembalikan nilai huruf kapital. Melempar [FormatException] bila salah.
String validasiNilai(String teks) {
  final huruf = teks.toUpperCase();
  bobot(huruf); // melempar exception bila huruf tidak dikenal
  return huruf;
}

/// Mengubah nilai huruf menjadi bobot angka.
int bobot(String huruf) => switch (huruf) {
      'A' => 4,
      'B' => 3,
      'C' => 2,
      'D' => 1,
      'E' => 0,
      _ => throw FormatException('Nilai harus A-E, bukan "$huruf".'),
    };

/// Menjumlahkan SKS seluruh mata kuliah.
int totalSks(List<MataKuliah> data) =>
    data.fold<int>(0, (jumlah, mk) => jumlah + mk.sks);

/// IP = jumlah (SKS x bobot) dibagi jumlah SKS.
double hitungIp(List<MataKuliah> data) {
  final sks = totalSks(data);
  if (sks == 0) return 0.0;

  final mutu = data.fold<int>(
    0,
    (jumlah, mk) => jumlah + mk.sks * bobot(mk.nilai),
  );
  return mutu / sks;
}

/// Predikat berdasarkan IP (sesuaikan dengan pedoman akademik).
String predikat(double ip) => switch (ip) {
      >= 3.51 => 'Dengan Pujian',
      >= 3.01 => 'Sangat Memuaskan',
      >= 2.76 => 'Memuaskan',
      >= 2.00 => 'Cukup',
      _ => 'Kurang',
    };

/// Nama mata kuliah dengan bobot di bawah 2 (nilai D atau E).
List<String> perluDiperbaiki(List<MataKuliah> data) => data
    .where((mk) => bobot(mk.nilai) < 2)
    .map((mk) => mk.nama)
    .toList();

/// Mencetak tabel KHS, bisa diurutkan dari nilai tertinggi.
void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final tampil = [...data]; // salinan agar urutan asli tidak berubah
  if (urutkan) {
    tampil.sort((a, b) => bobot(b.nilai).compareTo(bobot(a.nilai)));
  }

  final garis = '-' * 38;
  print('\n${'Mata Kuliah'.padRight(27)} SKS  Nilai');
  print(garis);
  for (final mk in tampil) {
    final sks = mk.sks.toString().padLeft(3);
    print('${mk.nama.padRight(27)} $sks  ${mk.nilai}');
  }
  print(garis);
}

/// Mencetak total SKS, IP, predikat, dan mata kuliah yang perlu diperbaiki.
void cetakRingkasan(List<MataKuliah> data) {
  // Dibulatkan 2 desimal agar predikat cocok dengan angka yang tampil.
  final ipTeks = hitungIp(data).toStringAsFixed(2);
  final ulang = perluDiperbaiki(data);

  print('Total SKS : ${totalSks(data)}');
  print('IP        : $ipTeks (${predikat(double.parse(ipTeks))})');
  print('Perlu diperbaiki: ${ulang.isEmpty ? '-' : ulang.join(', ')}');
}
