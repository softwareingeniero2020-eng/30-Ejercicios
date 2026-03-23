import 'dart:io';

void main() {
  int num, suma = 0;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  while (num != 0) {
    suma += num % 10;
    num ~/= 10;
  }

  print("Suma de dígitos: $suma");
}