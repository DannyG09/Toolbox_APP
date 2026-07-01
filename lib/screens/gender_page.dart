import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderPage extends StatefulWidget {
  const GenderPage({super.key});

  @override
  State<GenderPage> createState() => _GenderPageState();
}

class _GenderPageState extends State<GenderPage> {
  final TextEditingController _controller = TextEditingController();

  String nombre = "";
  String genero = "";
  int? cantidad;
  Color colorFondo = Colors.white;

  Future<void> obtenerGenero() async {
    if (_controller.text.trim().isEmpty) return;

    final url = Uri.parse(
      "https://api.genderize.io/?name=${_controller.text.trim()}",
    );

    try {
      final respuesta = await http.get(url);

      if (respuesta.statusCode == 200) {
        final data = jsonDecode(respuesta.body);

        setState(() {
          nombre = data["name"] ?? "";
          genero = data["gender"] ?? "Desconocido";
          cantidad = data["count"] ?? 0;

          if (genero == "male") {
            colorFondo = Colors.blue.shade100;
          } else if (genero == "female") {
            colorFondo = Colors.pink.shade100;
          } else {
            colorFondo = Colors.grey.shade300;
          }
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  IconData obtenerIcono() {
    if (genero == "male") {
      return Icons.male;
    } else if (genero == "female") {
      return Icons.female;
    }

    return Icons.help_outline;
  }

  Color obtenerColorIcono() {
    if (genero == "male") {
      return Colors.blue;
    } else if (genero == "female") {
      return Colors.pink;
    }

    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        title: const Text("Predicción de Género"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const SizedBox(height: 20),

            const Icon(
              Icons.person_search,
              size: 100,
              color: Colors.blue,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Ingrese un nombre",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: obtenerGenero,
              icon: const Icon(Icons.search),
              label: const Text("Predecir Género"),
            ),

            const SizedBox(height: 30),

            if (nombre.isNotEmpty) ...[
              Center(
                child: Icon(
                  obtenerIcono(),
                  size: 120,
                  color: obtenerColorIcono(),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        nombre.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "Género: $genero",
                        style: const TextStyle(fontSize: 22),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Coincidencias: $cantidad",
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}