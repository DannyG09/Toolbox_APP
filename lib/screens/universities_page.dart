import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class UniversitiesPage extends StatefulWidget {
  const UniversitiesPage({super.key});

  @override
  State<UniversitiesPage> createState() => _UniversitiesPageState();
}

class _UniversitiesPageState extends State<UniversitiesPage> {
  final TextEditingController controller =
  TextEditingController(text: "Dominican Republic");

  List universidades = [];
  bool loading = false;

  Future<void> buscarUniversidades() async {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      loading = true;
    });

    final url = Uri.parse(
        "https://adamix.net/proxy.php?country=${controller.text.trim()}");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      setState(() {
        universidades = jsonDecode(response.body);
        loading = false;
      });
    } else {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> abrirPagina(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  void initState() {
    super.initState();
    buscarUniversidades();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Universidades"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "País en inglés",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: buscarUniversidades,
              icon: const Icon(Icons.search),
              label: const Text("Buscar"),
            ),

            const SizedBox(height: 20),

            if (loading)
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),

            if (!loading)
              Expanded(
                child: ListView.builder(
                  itemCount: universidades.length,
                  itemBuilder: (context, index) {
                    final uni = universidades[index];

                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              uni["name"],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              "Dominio: ${uni["domains"][0]}",
                            ),

                            const SizedBox(height: 10),

                            Text(
                              uni["web_pages"][0],
                              style: const TextStyle(color: Colors.blue),
                            ),

                            const SizedBox(height: 15),

                            ElevatedButton.icon(
                              onPressed: () {
                                abrirPagina(
                                  uni["web_pages"][0],
                                );
                              },
                              icon: const Icon(Icons.language),
                              label: const Text("Visitar"),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}