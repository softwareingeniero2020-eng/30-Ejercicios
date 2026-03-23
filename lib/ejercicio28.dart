import 'dart:io';

void main() {
  int num, i = 1;

  print("Digite un número:");
  num = int.parse(stdin.readLineSync()!);

  while (i <= 10) {
    print("$num x $i = ${num * i}");
    i++;
  }
}