import 'dart:io';

void main() {
  int n, suma = 0;

  print("Digite un número:");
  n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= n; i++) {
    if (i % 2 == 0) {
      suma += i;
    }
  }

  print("La suma de los pares es: $suma");
}