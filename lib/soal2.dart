import 'dart:io';

class Bank {
  double saldo = 100000;

  void cekSaldo() {
    print("Saldo anda saat ini: Rp $saldo");
  }

  void setorTunai() {
    stdout.write("Masukkan jumlah setor: ");
    double setor = double.parse(stdin.readLineSync()!);
    saldo += setor;
    print("Setor berhasil. Saldo sekarang: Rp $saldo");
  }

  void tarikTunai() {
    stdout.write("Masukkan jumlah tarik: ");
    double tarik = double.parse(stdin.readLineSync()!);

    if (tarik <= saldo) {
      saldo -= tarik;
      print("Tarik berhasil. Saldo sekarang: Rp $saldo");
    } else {
      print("Saldo tidak mencukupi!");
    }
  }
}

void main() {
  Bank bank = Bank();
  
    print("\n=== Aplikasi System Bank (OOP) ===");
    print("1. Cek Saldo");
    print("2. Setor Tunai");
    print("3. Tarik Tunai");
    print("4. Keluar");

    stdout.write("Pilih menu: ");
    String? pilih = stdin.readLineSync();

    switch (pilih) {
      case '1':
        bank.cekSaldo();
        break;
      case '2':
        bank.setorTunai();
        break;
      case '3':
        bank.tarikTunai();
        break;
      case '4':
        print("Terima kasih telah menggunakan aplikasi.");    
        break;
      default:
        print("Menu tidak valid!");
    }
  
}
