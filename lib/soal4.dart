// Class Induk


class Pegawai {
  String nama;

  Pegawai(this.nama);

  double hitungGaji() {
    return 0;
  }
}


class PegawaiTetap extends Pegawai {
  double gajiPokok;
  double tunjangan;

  PegawaiTetap(
    String nama,
    this.gajiPokok,
    this.tunjangan,
  ) : super(nama);

  @override
  double hitungGaji() {
    return gajiPokok + tunjangan;
  }
}


class PegawaiKontrak extends Pegawai {
  double upahHarian;
  double hariMasuk;

  PegawaiKontrak(
  String nama,
  this.upahHarian,
  this.hariMasuk,):
  super(nama);

  @override
  double hitungGaji(){
    return upahHarian * hariMasuk;
  }
}

void main() {
  // Polymorphism: objek turunan disimpan dalam tipe class induk
  Pegawai pegawaiTetap = PegawaiTetap("Andi", 3000000, 500000);
  Pegawai pegawaiKontrak = PegawaiKontrak("Budi", 150000, 20);
  print('Pegawai Tetap');
  print("Nama  : ${pegawaiTetap.nama}");
  print("Gaji  : Rp ${pegawaiTetap.hitungGaji()}");

  print('\nPegawai Kontrak');
  print("Nama  : ${pegawaiKontrak.nama}");
  print("Gaji s : Rp ${pegawaiKontrak.hitungGaji()}");
}
