import 'dart:io';

void main() {
  double compra, descuento;

  print("Digite el valor de la compra:");
  compra = double.parse(stdin.readLineSync()!);

  if (compra > 2000) {
    descuento = compra * 0.10;
  } else if (compra > 1000) {
    descuento = compra * 0.05;
  } else {
    descuento = 0;
  }

  print("Descuento: $descuento");
  print("Total: ${compra - descuento}");
}