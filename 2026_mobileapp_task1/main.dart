void main() {
  tugas1();
  tugas2();
  tugas3();
  tugas4();
}

void tugas1() {
  List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];

  for (var i in a) {
    if (i < 8) {
      print(i);
    }
  }
}

void tugas2() {
  List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];
  List<int> b = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 89];
  Set<int> c = {};

  for (var i in a) {
    if (b.contains(i)) {
      c.add(i);
    }
  }

  print(c.toList());
}

void tugas3() {
  List<int> a = [1, 4, 9, 16, 25, 36, 49, 64, 81, 100];
  int i = 0;
  List<int> l = [];

  for (var e in a) {
    i = e;
    if (i.isEven) {
      l.add(i);
    }
  }

  print(l);
}

void tugas4() {
  String kalimat = "aku cinta padamu";
  reverseSentence(kalimat);
}

void reverseSentence(String sentence) {
  final splitted = sentence.split(" ");
  List<String> b = [];

  for (int i = splitted.length - 1; i >= 0; i--) {
    b.add(splitted[i]);
  }

  String a = b.join(" ");
  print(a);
}

// Nama : I Gede Hadrian Astrawinata
// NIM  : 23502410003
