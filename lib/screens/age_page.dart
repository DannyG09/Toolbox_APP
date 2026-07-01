import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgePage extends StatefulWidget {
  const AgePage({super.key});

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  final TextEditingController controller = TextEditingController();

  int? edad;
  bool loading = false;

  Future<void> consultarEdad() async {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      loading = true;
    });

    final url = Uri.parse(
      "https://api.agify.io/?name=${controller.text.trim()}",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        edad = data["age"];
        loading = false;
      });
    } else {
      setState(() {
        loading = false;
      });
    }
  }

  String categoria() {
    if (edad == null) return "";

    if (edad! < 18) return "Joven";

    if (edad! < 60) return "Adulto";

    return "Anciano";
  }

  String imagen() {
    if (edad == null) return "";

    if (edad! < 18) {
      return "assets/images/joven.jpg";
    }

    if (edad! < 60) {
      return "assets/images/adulto.jpg";
    }

    return "assets/images/anciano.jpg";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Predicción de Edad"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [

            const SizedBox(height: 20),

            const Icon(
              Icons.cake,
              size: 100,
              color: Colors.orange,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Ingrese un nombre",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: consultarEdad,
              child: const Text("Consultar Edad"),
            ),

            const SizedBox(height: 30),

            if (loading)
              const Center(
                child: CircularProgressIndicator(),
              ),

            if (!loading && edad != null)
              Card(
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [

                      Image.asset(
                        imagen(),
                        height: 180,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        "Edad: $edad años",
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        categoria(),
                        style: const TextStyle(
                          fontSize: 30,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}