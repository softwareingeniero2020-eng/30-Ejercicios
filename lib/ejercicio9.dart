import 'dart:io';

void main() {
  int a, b, c;

  print("Digite el primer número:");
  a = int.parse(stdin.readLineSync()!);

  print("Digite el segundo número:");
  b = int.parse(stdin.readLineSync()!);

  print("Digite el tercer número:");
  c = int.parse(stdin.readLineSync()!);

  int menor = a;

  if (b < menor) {
    menor = b;
  }
  if (c < menor) {
    menor = c;
  }

  print("El menor es: $menor");
}