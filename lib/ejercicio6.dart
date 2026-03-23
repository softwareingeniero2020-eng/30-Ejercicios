import 'dart:io';

void main() {
  int a, b, c;

  print("Digite el primer número:");
  a = int.parse(stdin.readLineSync()!);

  print("Digite el segundo número:");
  b = int.parse(stdin.readLineSync()!);

  print("Digite el tercer número:");
  c = int.parse(stdin.readLineSync()!);

  int mayor = a;

  if (b > mayor) {
    mayor = b;
  }
  if (c > mayor) {
    mayor = c;
  }

  print("El mayor es: $mayor");
}