import 'dart:io';

void main() {
  int a, b;

  print("Digite el primer número:");
  a = int.parse(stdin.readLineSync()!);

  print("Digite el segundo número:");
  b = int.parse(stdin.readLineSync()!);

  if (a > b) {
    print("El mayor es: $a");
  } else {
    print("El mayor es: $b");
  }
}