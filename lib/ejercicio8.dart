import 'dart:io';

void main() {
  double salario, aumento, nuevoSalario;

  print("Digite su salario:");
  salario = double.parse(stdin.readLineSync()!);

  if (salario < 1000) {
    aumento = salario * 0.15;
  } else {
    aumento = salario * 0.10;
  }

  nuevoSalario = salario + aumento;

  print("Aumento: $aumento");
  print("Nuevo salario: $nuevoSalario");
}