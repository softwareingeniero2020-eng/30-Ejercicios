import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '30 Ejercicios',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const ExerciseHomePage(),
    );
  }
}

class ExerciseConfig {
  final int id;
  final String title;
  final List<String> inputs;
  final String Function(List<String>) compute;

  ExerciseConfig({
    required this.id,
    required this.title,
    required this.inputs,
    required this.compute,
  });
}

String? toNumberError(String? value) {
  if (value == null || value.trim().isEmpty) return 'Campo requerido';
  if (double.tryParse(value.replaceAll(',', '.')) == null) return 'Debe ser número';
  return null;
}

List<int> parseIntList(String text) {
  if (text.trim().isEmpty) return [];
  return text.split(RegExp(r'[;,\s]+')).map((x) => int.parse(x)).toList();
}

List<double> parseDoubleList(String text) {
  if (text.trim().isEmpty) return [];
  return text
      .split(RegExp(r'[;,\s]+'))
      .map((x) => double.parse(x.replaceAll(',', '.')))
      .toList();
}

final List<ExerciseConfig> exercises = [
  ExerciseConfig(
    id: 1,
    title: 'Mayor de edad',
    inputs: ['Edad'],
    compute: (values) {
      final edad = int.parse(values[0]);
      return edad >= 18 ? 'Eres mayor de edad' : 'No eres mayor de edad';
    },
  ),
  ExerciseConfig(
    id: 2,
    title: 'Descuento por compra',
    inputs: ['Valor compra'],
    compute: (values) {
      final compra = double.parse(values[0].replaceAll(',', '.'));
      final descuento = compra > 2000
          ? compra * 0.10
          : compra > 1000
              ? compra * 0.05
              : 0.0;
      return 'Descuento: ${descuento.toStringAsFixed(2)}\nTotal: ${(compra - descuento).toStringAsFixed(2)}';
    },
  ),
  ExerciseConfig(
    id: 3,
    title: 'Positivo/Negativo/Cero',
    inputs: ['Número'],
    compute: (values) {
      final num = double.parse(values[0].replaceAll(',', '.'));
      if (num > 0) return 'Positivo';
      if (num < 0) return 'Negativo';
      return 'Es cero';
    },
  ),
  ExerciseConfig(
    id: 4,
    title: 'Mayor de dos números',
    inputs: ['A', 'B'],
    compute: (values) {
      final a = double.parse(values[0].replaceAll(',', '.'));
      final b = double.parse(values[1].replaceAll(',', '.'));
      return 'El mayor es: ${a > b ? a : b}';
    },
  ),
  ExerciseConfig(
    id: 5,
    title: 'Par o impar',
    inputs: ['Número entero'],
    compute: (values) {
      final num = int.parse(values[0]);
      return num % 2 == 0 ? 'Es par' : 'Es impar';
    },
  ),
  ExerciseConfig(
    id: 6,
    title: 'Mayor de tres números',
    inputs: ['A', 'B', 'C'],
    compute: (values) {
      final a = double.parse(values[0].replaceAll(',', '.'));
      final b = double.parse(values[1].replaceAll(',', '.'));
      final c = double.parse(values[2].replaceAll(',', '.'));
      final mayor = [a, b, c].reduce((v, e) => e > v ? e : v);
      return 'El mayor es: $mayor';
    },
  ),
  ExerciseConfig(
    id: 7,
    title: 'Aprobado/Reprobado',
    inputs: ['Nota (0-100)'],
    compute: (values) {
      final nota = double.parse(values[0].replaceAll(',', '.'));
      return nota >= 70 ? 'Aprobado' : 'Reprobado';
    },
  ),
  ExerciseConfig(
    id: 8,
    title: 'Aumento salarial',
    inputs: ['Salario'],
    compute: (values) {
      final salario = double.parse(values[0].replaceAll(',', '.'));
      final aumento = salario < 1000 ? salario * 0.15 : salario * 0.10;
      final nuevo = salario + aumento;
      return 'Aumento: ${aumento.toStringAsFixed(2)}\nNuevo salario: ${nuevo.toStringAsFixed(2)}';
    },
  ),
  ExerciseConfig(
    id: 9,
    title: 'Menor de tres números',
    inputs: ['A', 'B', 'C'],
    compute: (values) {
      final a = double.parse(values[0].replaceAll(',', '.'));
      final b = double.parse(values[1].replaceAll(',', '.'));
      final c = double.parse(values[2].replaceAll(',', '.'));
      final menor = [a, b, c].reduce((v, e) => e < v ? e : v);
      return 'El menor es: $menor';
    },
  ),
  ExerciseConfig(
    id: 10,
    title: 'Clasificación por edad',
    inputs: ['Edad'],
    compute: (values) {
      final edad = int.parse(values[0]);
      if (edad <= 12) return 'Niño';
      if (edad <= 17) return 'Adolescente';
      return 'Adulto';
    },
  ),
  ExerciseConfig(
    id: 11,
    title: 'Tabla de multiplicar',
    inputs: ['Número'],
    compute: (values) {
      final num = int.parse(values[0]);
      final buffer = StringBuffer();
      for (var i = 1; i <= 10; i++) {
        buffer.writeln('$num x $i = ${num * i}');
      }
      return buffer.toString();
    },
  ),
  ExerciseConfig(
    id: 12,
    title: 'Suma 1..N',
    inputs: ['N'],
    compute: (values) {
      final n = int.parse(values[0]);
      final suma = n * (n + 1) ~/ 2;
      return 'La suma es: $suma';
    },
  ),
  ExerciseConfig(
    id: 13,
    title: 'Factorial',
    inputs: ['Número'],
    compute: (values) {
      final num = int.parse(values[0]);
      var factorial = 1;
      for (var i = 1; i <= num; i++) factorial *= i;
      return 'El factorial es: $factorial';
    },
  ),
  ExerciseConfig(
    id: 14,
    title: 'Conteo positivos/negativos/ceros',
    inputs: ['Número 1', 'Número 2', 'Número 3', 'Número 4', 'Número 5'],
    compute: (values) {
      var pos = 0, neg = 0, ceros = 0;
      for (var v in values) {
        final n = int.parse(v);
        if (n > 0) pos++;
        else if (n < 0) neg++;
        else ceros++;
      }
      return 'Positivos: $pos\nNegativos: $neg\nCeros: $ceros';
    },
  ),
  ExerciseConfig(
    id: 15,
    title: 'Promedio de lista',
    inputs: ['Números separados por coma'],
    compute: (values) {
      final lista = parseDoubleList(values[0]);
      if (lista.isEmpty) return 'Inserta números';
      final suma = lista.reduce((a, b) => a + b);
      return 'Promedio: ${(suma / lista.length).toStringAsFixed(2)}';
    },
  ),
  ExerciseConfig(
    id: 16,
    title: 'Números pares 1..N',
    inputs: ['N'],
    compute: (values) {
      final n = int.parse(values[0]);
      final pares = [for (var i = 1; i <= n; i++) if (i % 2 == 0) i];
      return pares.isEmpty ? 'No hay pares' : pares.join(', ');
    },
  ),
  ExerciseConfig(
    id: 17,
    title: 'Suma pares 1..N',
    inputs: ['N'],
    compute: (values) {
      final n = int.parse(values[0]);
      var suma = 0;
      for (var i = 1; i <= n; i++) if (i % 2 == 0) suma += i;
      return 'La suma de los pares es: $suma';
    },
  ),
  ExerciseConfig(
    id: 18,
    title: 'Mayor de lista',
    inputs: ['Números separados por coma'],
    compute: (values) {
      final lista = parseDoubleList(values[0]);
      if (lista.isEmpty) return 'Inserta números';
      return 'El mayor es: ${lista.reduce((a, b) => a > b ? a : b)}';
    },
  ),
  ExerciseConfig(
    id: 19,
    title: 'Contar pares e impares',
    inputs: ['Números separados por coma'],
    compute: (values) {
      final lista = parseIntList(values[0]);
      var pares = 0, impares = 0;
      for (var n in lista) {
        if (n % 2 == 0) pares++;
        else impares++;
      }
      return 'Pares: $pares\nImpares: $impares';
    },
  ),
  ExerciseConfig(
    id: 20,
    title: 'Número primo',
    inputs: ['Número'],
    compute: (values) {
      final num = int.parse(values[0]);
      if (num <= 1) return 'No es primo';
      for (var i = 2; i * i <= num; i++) {
        if (num % i == 0) return 'No es primo';
      }
      return 'Es primo';
    },
  ),
  ExerciseConfig(
    id: 21,
    title: 'Invertir número',
    inputs: ['Número'],
    compute: (values) {
      var num = int.parse(values[0]);
      var invertido = 0;
      while (num != 0) {
        invertido = invertido * 10 + (num % 10);
        num ~/= 10;
      }
      return 'Número invertido: $invertido';
    },
  ),
  ExerciseConfig(
    id: 22,
    title: 'Cantidad de dígitos',
    inputs: ['Número'],
    compute: (values) {
      var num = int.parse(values[0]).abs();
      if (num == 0) return 'Cantidad de dígitos: 1';
      var c = 0;
      while (num != 0) {
        c++;
        num ~/= 10;
      }
      return 'Cantidad de dígitos: $c';
    },
  ),
  ExerciseConfig(
    id: 23,
    title: 'Suma dígitos',
    inputs: ['Número'],
    compute: (values) {
      var num = int.parse(values[0]).abs();
      var suma = 0;
      while (num != 0) {
        suma += num % 10;
        num ~/= 10;
      }
      return 'Suma de dígitos: $suma';
    },
  ),
  ExerciseConfig(
    id: 24,
    title: 'Número palíndromo',
    inputs: ['Número'],
    compute: (values) {
      final original = values[0].trim();
      final reverse = original.split('').reversed.join();
      return original == reverse ? 'Es palíndromo' : 'No es palíndromo';
    },
  ),
  ExerciseConfig(
    id: 25,
    title: 'Imprimir y sumar 1..N',
    inputs: ['N'],
    compute: (values) {
      final n = int.parse(values[0]);
      var suma = 0;
      final buffer = StringBuffer();
      for (var i = 1; i <= n; i++) {
        buffer.writeln(i);
        suma += i;
      }
      buffer.writeln('La suma total es: $suma');
      return buffer.toString();
    },
  ),
  ExerciseConfig(
    id: 26,
    title: 'Serie Fibonacci',
    inputs: ['Términos'],
    compute: (values) {
      final n = int.parse(values[0]);
      var a = 0, b = 1;
      final buffer = StringBuffer();
      for (var i = 1; i <= n; i++) {
        buffer.writeln(a);
        final siguiente = a + b;
        a = b;
        b = siguiente;
      }
      return buffer.toString();
    },
  ),
  ExerciseConfig(
    id: 27,
    title: 'Factorial (while)',
    inputs: ['Número'],
    compute: (values) {
      var num = int.parse(values[0]);
      var factorial = 1;
      var i = 1;
      while (i <= num) {
        factorial *= i;
        i++;
      }
      return 'Factorial: $factorial';
    },
  ),
  ExerciseConfig(
    id: 28,
    title: 'Tabla de multiplicar (while)',
    inputs: ['Número'],
    compute: (values) {
      final num = int.parse(values[0]);
      var i = 1;
      final buffer = StringBuffer();
      while (i <= 10) {
        buffer.writeln('$num x $i = ${num * i}');
        i++;
      }
      return buffer.toString();
    },
  ),
  ExerciseConfig(
    id: 29,
    title: 'Suma hasta 0',
    inputs: ['Números separados por coma (termine con 0)'],
    compute: (values) {
      final lista = parseIntList(values[0]);
      var suma = 0;
      for (var num in lista) {
        if (num == 0) break;
        suma += num;
      }
      return 'La suma total es: $suma';
    },
  ),
  ExerciseConfig(
    id: 30,
    title: 'Menú simple',
    inputs: ['Opción (1=saludar, 2=sumar, 3=salir)', 'Primer número (opción 2)', 'Segundo número (opción 2)'],
    compute: (values) {
      final opcion = int.parse(values[0]);
      if (opcion == 1) return 'Hola, bienvenido!';
      if (opcion == 2) {
        final a = int.parse(values[1]);
        final b = int.parse(values[2]);
        return 'Resultado: ${a + b}';
      }
      if (opcion == 3) return 'Saliendo...';
      return 'Opción inválida';
    },
  ),
];

class ExerciseHomePage extends StatefulWidget {
  const ExerciseHomePage({super.key});

  @override
  State<ExerciseHomePage> createState() => _ExerciseHomePageState();
}

class _ExerciseHomePageState extends State<ExerciseHomePage> {
  int selected = 1;
  String outputText = '';
  final _formKey = GlobalKey<FormState>();
  final Map<int, List<TextEditingController>> controllers = {};

  @override
  void initState() {
    super.initState();
    for (var item in exercises) {
      controllers[item.id] = item.inputs.map((_) => TextEditingController()).toList();
    }
  }

  @override
  void dispose() {
    for (var entry in controllers.entries) {
      for (var c in entry.value) {
        c.dispose();
      }
    }
    super.dispose();
  }

  ExerciseConfig get currentExercise => exercises.firstWhere((e) => e.id == selected);

  void executeExercise() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final values = controllers[selected]!.map((c) => c.text.trim()).toList();
    try {
      final result = currentExercise.compute(values);
      setState(() {
        outputText = result;
      });
    } catch (e) {
      setState(() {
        outputText = 'Error: ${e.toString()}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('30 Ejercicios'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Selecciona un ejercicio:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                DropdownButton<int>(
                  value: selected,
                  isExpanded: true,
                  items: exercises
                      .map((e) => DropdownMenuItem(value: e.id, child: Text('${e.id}. ${e.title}')))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selected = value;
                        outputText = '';
                      });
                    }
                  },
                ),
                const SizedBox(height: 16),
                ...List.generate(currentExercise.inputs.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: TextFormField(
                      controller: controllers[selected]![index],
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                        labelText: currentExercise.inputs[index],
                      ),
                      keyboardType: TextInputType.number,
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) return 'Campo requerido';
                        return null;
                      },
                    ),
                  );
                }),
                ElevatedButton.icon(
                  onPressed: executeExercise,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Ejecutar'),
                ),
                const SizedBox(height: 16),
                const Text('Resultado:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
                  child: Text(outputText.isEmpty ? 'Aquí se mostrará la salida' : outputText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
