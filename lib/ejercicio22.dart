import 'dart:io';

void main() {
  int num, contador = 0;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  if (num == 0) {
    contador = 1;
  } else {
    while (num != 0) {
      num ~/= 10;
      contador++;
    }
  }

  print("Cantidad de dígitos: $contador");
}