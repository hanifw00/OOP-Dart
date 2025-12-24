

void main(){
 segitiga luas = segitiga(0.5, 20.0, 30.0);

 var luasSegitiga = luas.luasSegitiga();
 print('Luas Segitiga: $luasSegitiga');
 
}

class segitiga {
  double? setengah;
  double? alas;
  double? tinggi;
  double? luas;

  segitiga(this.setengah, this.alas, this.tinggi);

  double luasSegitiga() {
   return setengah!*alas!*tinggi!;
  }
  
} 