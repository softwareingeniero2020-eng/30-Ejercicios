import 'dart:io';

void main() {
  double nota;

  print("Digite la nota:");
  nota = double.parse(stdin.readLineSync()!);

  if (nota >= 70) {
    print("Aprobado");
  } else {
    print("Reprobado");
  }
}