void main() {
  nomor1();
  nomor2();
  nomor3();
  nomor4();
  nomor5();
  nomor6();
  nomor7();
}

void nomor1() {
  String nama = "Ian";
  int umur = 20;

  print(
    "Halo $nama !!, Umur kamu kurang ${100 - umur} tahun lagi buat jadi 100 tahun",
  );
}

void nomor2() {
  int pesanan = 20;
  if (pesanan % 2 == 0) {
    print("Pesanan Genap");
  } else {
    print("Pesanan Ganjil");
  }
}

void nomor3() {
  List<int> a = [1, 1, 2, 3, 4, 8, 13, 21, 34, 55, 89];
  for (int i in a) {
    if (i < 5) {
      print(i);
    }
  }
}

void nomor4() {
  int bilangan = 27;
  List<int> pembagi = [];
  for (int i = 1; i <= 27; i++) {
    if (bilangan % i == 0) {
      pembagi.add(i);
    }
  }
  print(pembagi);
}

void nomor5() {
  List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];
  List<int> b = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 89];
  Set<int> c = {};

  for (int x in a) {
    for (int y in b) {
      if (x == y) {
        c.add(x);
      }
    }
  }
  print(c);
}

void nomor6() {
  String kata = "katak";
  String kataTerbalik = "";

  for (int i = kata.length - 1; i >= 0; i--) {
    kataTerbalik = kataTerbalik + kata[i];
  }

  if (kata == kataTerbalik) {
    print("Palindrom");
  } else {
    print("Bukan Palindrom");
  }
}

void nomor7() {
  List<int> a = [1, 4, 9, 16, 25, 36, 49, 64, 81, 100];
  List<int> b = [];

  for (int i = 0; i < a.length; i++) {
    int c = a[i];

    if (c % 2 == 0) {
      b.add(c);
    }
  }

  print(b);
}
