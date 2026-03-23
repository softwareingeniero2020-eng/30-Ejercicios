import 'dart:io';

void main() {
  int num;
  int suma = 0;

  do {
    print("Digite un número (0 para salir):");
    num = int.parse(stdin.readLineSync()!);
    suma += num;
  } while (num != 0);

  print("La suma total es: $suma");
}