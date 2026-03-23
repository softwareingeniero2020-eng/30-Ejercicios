import 'dart:io';

void main() {
  int num, factorial = 1, i = 1;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  while (i <= num) {
    factorial *= i;
    i++;
  }

  print("Factorial: $factorial");
}