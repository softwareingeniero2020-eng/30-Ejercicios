import 'dart:io';

void main() {
  int n, suma = 0;

  print("Digite un número:");
  n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= n; i++) {
    print(i);
    suma += i;
  }

  print("La suma total es: $suma");
}