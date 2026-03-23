import 'dart:io';

void main() {
  int edad;

  print("Digite su edad:");
  edad = int.parse(stdin.readLineSync()!);

  if (edad <= 12) {
    print("Niño");
  } else if (edad <= 17) {
    print("Adolescente");
  } else {
    print("Adulto");
  }
}