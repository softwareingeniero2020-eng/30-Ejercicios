import 'dart:io';

void main() {
  int num;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  if (num > 0) {
    print("Positivo");
  } else if (num < 0) {
    print("Negativo");
  } else {
    print("Es cero");
  }
}