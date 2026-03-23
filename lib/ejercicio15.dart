import 'dart:io';

void main() {
  int n;
  double num, suma = 0;

  print("¿Cuántos números desea ingresar?");
  n = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= n; i++) {
    print("Digite un número:");
    num = double.parse(stdin.readLineSync()!);
    suma += num;
  }

  double promedio = suma / n;

  print("El promedio es: $promedio");
}