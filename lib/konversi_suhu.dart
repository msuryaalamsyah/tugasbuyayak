import 'dart:io';

double celciusToFanhrenheit(double celcius) {
  return (celcius * 9 / 5) + 32;
}

double celciusToKelvin(double celcius) {
  return celcius + 273.15;
}

double fanhrenheitToCelcius(double fanhrenheit) {
  return (fanhrenheit - 32) * 5 / 9;
}

double fanhrenheitToKelvin(double fanhrenheit) {
  return (fanhrenheit - 32) * 5 / 9 + 273.15;
}

double kelvinToCelcius(double kelvin) {
  return kelvin - 273.15;
}

double kelvinToFanhrenheit(double kelvin) {
  return celciusToFanhrenheit(kelvinToCelcius(kelvin));
}

void tampilkanHasil(String jenisKonversi, double nilaiAwal, double hasil) {
  print("Hasil konversi $jenisKonversi dari $nilaiAwal adalah $hasil");
}

// PROGRAM UTAMA
void main() {
  while (true) {
    print("Pilih jenis konversi suhu:");
    print("1. Celcius ke Fanhrenheit");
    print("2. Celcius ke Kelvin");
    print("3. Fanhrenheit ke Celcius");
    print("4. Fanhrenheit ke Kelvin");
    print("5. Kelvin ke Celcius");
    print("6. Kelvin ke Fanhrenheit");
    stdout.write("Masukkan pilihan (1-6): ");
    String? pilihan = stdin.readLineSync();

    if (pilihan == null || !['1', '2', '3', '4', '5', '6'].contains(pilihan)) {
      print("Pilihan tidak valid. Silakan coba lagi.");
      continue;
    }

    stdout.write("Masukkan nilai suhu yang akan dikonversi: ");
    double nilaiAwal = double.parse(stdin.readLineSync()!);
    double hasil;
    String jenisKonversi;

    switch (pilihan) {
      case '1':
        hasil = celciusToFanhrenheit(nilaiAwal);
        jenisKonversi = "Celcius ke Fanhrenheit";
        break;
      case '2':
        hasil = celciusToKelvin(nilaiAwal);
        jenisKonversi = "Celcius ke Kelvin";
        break;
      case '3':
        hasil = fanhrenheitToCelcius(nilaiAwal);
        jenisKonversi = "Fanhrenheit ke Celcius";
        break;
      case '4':
        hasil = fanhrenheitToKelvin(nilaiAwal);
        jenisKonversi = "Fanhrenheit ke Kelvin";
        break;
      case '5':
        hasil = kelvinToCelcius(nilaiAwal);
        jenisKonversi = "Kelvin ke Celcius";
        break;
      case '6':
        hasil = kelvinToFanhrenheit(nilaiAwal);
        jenisKonversi = "Kelvin ke Fanhrenheit";
        break;
      default:
        print("Terjadi kesalahan.");
        continue;
    }

    tampilkanHasil(jenisKonversi, nilaiAwal, hasil);

    stdout.write("Apakah Anda ingin melakukan konversi lain? (y/n): ");
    String? lanjut = stdin.readLineSync();
    if (lanjut == null || lanjut.toLowerCase() != 'y') {
      break;
    }
  }
}