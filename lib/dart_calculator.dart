import 'dart:io';

double tambah(double a, double b) => a + b;
double kurang(double a, double b) => a - b;
double kali(double a, double b) => a * b;
double bagi(double a, double b) {
  if (b == 0) {
    print("Error: Pembagian dengan nol tidak diperbolehkan.");
    return double.nan;
  }
  return a / b;
}

void main() {
  while (true) {
    stdout.write("Masukkan angka pertama: ");
    double angka1 = double.parse(stdin.readLineSync()!);
    stdout.write("Masukkan angka kedua: ");
    double angka2 = double.parse(stdin.readLineSync()!);

    stdout.write("Pilih operasi (+, -, *, /): ");
    String operasi = stdin.readLineSync()!;

    double hasil;
    switch (operasi) {
      case '+':
        hasil = tambah(angka1, angka2);
        break;
      case '-':
        hasil = kurang(angka1, angka2);
        break;
      case '*':
        hasil = kali(angka1, angka2);
        break;
      case '/':
        hasil = bagi(angka1, angka2);
        break;
      default:
        print("Operasi tidak dikenali.");
        continue;
    }
    
    print("Hasil: $angka1 $operasi $angka2 = $hasil");

    stdout.write("Apakah Anda ingin melakukan operasi lain? (y/n): ");
    String? lanjut = stdin.readLineSync()!;
    if (lanjut == null || lanjut.toLowerCase() != 'y') {
      break;
    }
  }
}