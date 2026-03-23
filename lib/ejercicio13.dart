import 'dart:io';

void main() {
  int num, factorial = 1;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= num; i++) {
    factorial *= i;
  }

  print("El factorial es: $factorial");
}