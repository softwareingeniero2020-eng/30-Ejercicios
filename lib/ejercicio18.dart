import 'dart:io';

void main() {
  int n;
  double num, mayor;

  print("¿Cuántos números desea ingresar?");
  n = int.parse(stdin.readLineSync()!);

  print("Digite un número:");
  mayor = double.parse(stdin.readLineSync()!);

  for (int i = 2; i <= n; i++) {
    print("Digite un número:");
    num = double.parse(stdin.readLineSync()!);

    if (num > mayor) {
      mayor = num;
    }
  }

  print("El mayor es: $mayor");
}