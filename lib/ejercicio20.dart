import 'dart:io';

void main() {
  int num;
  bool esPrimo = true;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  if (num <= 1) {
    esPrimo = false;
  } else {
    for (int i = 2; i < num; i++) {
      if (num % i == 0) {
        esPrimo = false;
        break;
      }
    }
  }

  if (esPrimo) {
    print("Es primo");
  } else {
    print("No es primo");
  }
}