void main(List<String> args) {
  Lingkaran lingkaran = Lingkaran();
  lingkaran.setRuas(7);
  print('Ruas : ${lingkaran.getRuas()}');
  print('Luas : ${lingkaran.hitungRuas()}');

}


class Lingkaran {
  late double _ruas;

  void setRuas(double value) {
    if (value > 0) {
      _ruas = value;
    } else {
      _ruas = value;
    }
  }

  double getRuas(){
    return _ruas;
  }

  double hitungRuas(){
    return _ruas* _ruas;
  }
}