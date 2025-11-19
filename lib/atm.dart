import 'dart:io';

double saldo = 0;

double saldoTeman = 50000;

double saldoMinimal = 50000;

List<String> riwayat = [];

double cekSaldo({required double saldo}) {
  return saldo;
}

double setorTunai({required double saldo, required double jumlah}) {
  return saldo + jumlah;
}

double tarikTunai({required double saldo, required double jumlah}) {
  if (saldo - jumlah >= saldoMinimal) {
    saldo -= jumlah;
    print("BERHASIL MENARIK TUNAI Rp $jumlah");
  } else {
    print("GAGAL! Minimal saldo Rp $saldoMinimal harus tersisa.");
  }
  return saldo;
}

Map<String, double> transfer({
  required double saldoPengirim,
  required double saldoPenerima,
  required double jumlah,
}) {
  if (saldoPengirim - jumlah >= saldoMinimal) {
    saldoPengirim -= jumlah;
    saldoPenerima += jumlah;
    print("Transfer Rp $jumlah berhasil!");
  } else {
    print("Transfer gagal! Saldo minimal Rp $saldoMinimal harus tersisa.");
  }
  return {"pengirim": saldoPengirim, "penerima": saldoPenerima};
}

void main() {
  while (true) {
    print("\n=== SELAMAT DATANG DI GOMBENG BANK ===");
    print("1. CEK SALDO");
    print("2. SETOR TUNAI");
    print("3. TARIK TUNAI");
    print("4. TRANSFER");
    print("5. RIWAYAT TRANSAKSI");
    print("6. KELUAR");

    stdout.write("MASUKAN PILIHAN : ");
    String? pilih = stdin.readLineSync();

  switch (pilih) {
      case '1':
        print("SALDO ANDA : Rp ${cekSaldo(saldo: saldo)}");
        riwayat.add("Cek saldo: Rp $saldo");
        break;

      case '2':
        stdout.write("MASUKAN JUMLAH SETOR : ");
        double jumlah = double.parse(stdin.readLineSync()!);
        saldo = setorTunai(saldo: saldo, jumlah: jumlah);
        print("JUMLAH SALDO : Rp $saldo");
        riwayat.add("Setor tunai Rp $jumlah, saldo: Rp $saldo");
        break;

      case '3':
        stdout.write("MASUKAN JUMLAH TARIK : ");
        double jumlah = double.parse(stdin.readLineSync()!);
        double saldoBaru = tarikTunai(saldo: saldo, jumlah: jumlah);
        if (saldoBaru != saldo) {
          saldo = saldoBaru;
          riwayat.add("Tarik tunai Rp $jumlah, saldo: Rp $saldo");
        }
        break;

      case '4':
        stdout.write("MASUKAN JUMLAH TRANSFER : ");
        double jumlah = double.parse(stdin.readLineSync()!);
        var hasil = transfer(
          saldoPengirim: saldo,
          saldoPenerima: saldoTeman,
          jumlah: jumlah,
        );
        saldo = hasil["pengirim"]!;
        saldoTeman = hasil["penerima"]!;
        riwayat.add("Transfer Rp $jumlah, saldo: Rp $saldo");
        break;

      case '5':
        print("\n=== RIWAYAT TRANSAKSI ===");
        for (var r in riwayat) {
          print(r);
        }
        break;

      case '6':
        print("Terima kasih sudah menggunakan ATM GOMBENG BANK!");
        return;

      default:
        print("Menu tidak valid!");
    }
  }
}