import 'dart:io';

void main() {
  int num, positivos = 0, negativos = 0, ceros = 0;

  for (int i = 1; i <= 5; i++) {
    print("Digite un número:");
    num = int.parse(stdin.readLineSync()!);

    if (num > 0) {
      positivos++;
    } else if (num < 0) {
      negativos++;
    } else {
      ceros++;
    }
  }

  print("Positivos: $positivos");
  print("Negativos: $negativos");
  print("Ceros: $ceros");
}