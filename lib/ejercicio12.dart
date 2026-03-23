import 'dart:io';

void main() {
  int n, suma = 0;

  print("Digite un número:");
  n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= n; i++) {
    suma += i;
  }

  print("La suma es: $suma");
}