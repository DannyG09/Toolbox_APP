import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class WordpressPage extends StatefulWidget {
  const WordpressPage({super.key});

  @override
  State<WordpressPage> createState() => _WordpressPageState();
}

class _WordpressPageState extends State<WordpressPage> {
  List posts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarNoticias();
  }

  Future<void> cargarNoticias() async {
    final url = Uri.parse(
      "https://kinsta.com/wp-json/wp/v2/posts?per_page=3&_embed",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        setState(() {
          posts = jsonDecode(response.body);
          loading = false;
        });
      } else {
        setState(() {
          loading = false;
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
      });
    }
  }

  String limpiarHtml(String texto) {
    return texto
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll("&#8217;", "'")
        .replaceAll("&amp;", "&")
        .replaceAll("&#8230;", "...");
  }

  Future<void> abrir(String link) async {
    final uri = Uri.parse(link);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Noticias WordPress"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
        padding: const EdgeInsets.all(15),
        children: [
          Center(
            child: Image.network(
              "https://kinsta.com/wp-content/uploads/2022/02/kinsta-logo.png",
              height: 80,
            ),
          ),

          const SizedBox(height: 20),

          ...posts.map((post) {
            return Card(
              elevation: 8,
              margin: const EdgeInsets.only(bottom: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      limpiarHtml(post["title"]["rendered"]),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      limpiarHtml(post["excerpt"]["rendered"]),
                      style: const TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.language),
                        label: const Text("Visitar noticia"),
                        onPressed: () {
                          abrir(post["link"]);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}