import 'dart:io';

void main() {
  int num;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  if (num % 2 == 0) {
    print("Es par");
  } else {
    print("Es impar");
  }
}