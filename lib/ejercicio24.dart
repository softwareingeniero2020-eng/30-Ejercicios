import 'dart:io';

void main() {
  int num, original, invertido = 0;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  original = num;

  while (num != 0) {
    int digito = num % 10;
    invertido = invertido * 10 + digito;
    num ~/= 10;
  }

  if (original == invertido) {
    print("Es palíndromo");
  } else {
    print("No es palíndromo");
  }
}