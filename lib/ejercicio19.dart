import 'dart:io';

void main() {
  int n, num, pares = 0, impares = 0;

  print("¿Cuántos números desea ingresar?");
  n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= n; i++) {
    print("Digite un número:");
    num = int.parse(stdin.readLineSync()!);

    if (num % 2 == 0) {
      pares++;
    } else {
      impares++;
    }
  }

  print("Pares: $pares");
  print("Impares: $impares");
}