import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Future<void> abrirGitHub() async {
    final uri = Uri.parse("https://github.com/DannyG09");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> abrirCorreo() async {
    final uri = Uri.parse("20240092@itla.edu.do");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Acerca de"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [

                const SizedBox(height: 10),

                const CircleAvatar(
                  radius: 70,
                  backgroundImage:
                  AssetImage("assets/images/mi_foto.jpg"),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Danny Guerrero",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Desarrollador Software",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),

                const Divider(height: 40),

                ListTile(
                  leading: const Icon(Icons.badge),
                  title: const Text("Matrícula"),
                  subtitle: const Text("2024-0092"), // Cambiar
                ),

                ListTile(
                  leading: const Icon(Icons.email),
                  title: const Text("Correo"),
                  subtitle: const Text("20240092@itla.edu.do"),
                ),

                ListTile(
                  leading: const Icon(Icons.phone),
                  title: const Text("Teléfono"),
                  subtitle: const Text("829-921-2615"),
                ),

                ListTile(
                  leading: const Icon(Icons.location_on),
                  title: const Text("País"),
                  subtitle: const Text("República Dominicana"),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.code),
                    label: const Text("GitHub"),
                    onPressed: abrirGitHub,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.email),
                    label: const Text("Enviar correo"),
                    onPressed: abrirCorreo,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Disponible para oportunidades laborales en desarrollo móvil con Flutter.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}