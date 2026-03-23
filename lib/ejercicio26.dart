import 'dart:io';

void main() {
  int n;

  print("¿Cuántos términos desea?");
  n = int.parse(stdin.readLineSync()!);

  int a = 0, b = 1;

  for (int i = 1; i <= n; i++) {
    print(a);
    int siguiente = a + b;
    a = b;
    b = siguiente;
  }
}