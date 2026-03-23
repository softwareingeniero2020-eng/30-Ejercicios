import 'dart:io';

void main() {
  int opcion;

  do {
    print("\n--- MENÚ ---");
    print("1. Saludar");
    print("2. Sumar dos números");
    print("3. Salir");

    opcion = int.parse(stdin.readLineSync()!);

    switch (opcion) {
      case 1:
        print("Hola, bienvenido!");
        break;

      case 2:
        print("Digite el primer número:");
        int a = int.parse(stdin.readLineSync()!);

        print("Digite el segundo número:");
        int b = int.parse(stdin.readLineSync()!);

        print("Resultado: ${a + b}");
        break;

      case 3:
        print("Saliendo...");
        break;

      default:
        print("Opción inválida");
    }
  } while (opcion != 3);
}