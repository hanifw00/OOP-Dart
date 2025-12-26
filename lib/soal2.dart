import 'dart:io';

void main(){
  Bank bank = Bank();
  String ulang = 'y';

while (ulang.toLowerCase() == 'y'){ 
  print("\n=== Aplikasi System Bank (OOP) ===");
  print("1. Cek Saldo");
  print("2. Setor Tunai");
  print("3. Tarik Tunai");
  print("4. Keluar");
  stdout.write('Pilih menu : ');
  String? pilih = stdin.readLineSync();

  switch(pilih){
    case '1':
      bank.cekSaldo();
      break;
    case'2':
      bank.setorTunai();
      break;
    case '3':
      bank.tarikTunai();
      break;
    case '4':
      print('Terima kasih telah menggunakan Bank Kami');
      break;
    default :
      print('Menu tidak valid');
  }
    stdout.write('Apakah Ada yang Ingin Dilakukan Kembali? (y/n) : ');
    ulang = stdin.readLineSync()!;
  }
}

  
  


class Bank{
  double _saldo = 0;    
    void cekSaldo(){
      print("Saldo anda saat ini: Rp $_saldo");
    }
  
  void setorTunai(){
    double setor;
    stdout.write("Masukkan jumlah setor: ");
    setor = double.parse(stdin.readLineSync()!);
    _saldo+=setor;
    print('Setor tunai berhasil, saldo anda sekarang adalah $_saldo');
  }

  void tarikTunai (){
    double tarik;   
    stdout.write("Masukkan jumlah tarik: ");
    tarik = double.parse(stdin.readLineSync()!);
    if(_saldo > tarik){
     _saldo -= tarik;
      print('Tarik tunai berhasil, saldo anda sekarang adalah $_saldo');
    }else{
      print('saldo tiddak mencukupi');
    }

  }
}