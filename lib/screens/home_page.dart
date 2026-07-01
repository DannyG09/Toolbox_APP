import 'package:flutter/material.dart';
import 'gender_page.dart';
import 'age_page.dart';
import 'universities_page.dart';
import 'weather_page.dart';
import 'pokemon_page.dart';
import 'wordpress_page.dart';
import 'about_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Map<String, dynamic>> _herramientas = [
    {
      "titulo": "Predicción de Género",
      "icono": Icons.person_rounded,
      "color": Color(0xFF4F8EF7),
    },
    {
      "titulo": "Predicción de Edad",
      "icono": Icons.cake_rounded,
      "color": Color(0xFFFF9F43),
    },
    {
      "titulo": "Universidades",
      "icono": Icons.school_rounded,
      "color": Color(0xFF2ED573),
    },
    {
      "titulo": "Clima RD",
      "icono": Icons.cloud_rounded,
      "color": Color(0xFF17C0EB),
    },
    {
      "titulo": "Pokémon",
      "icono": Icons.catching_pokemon_rounded,
      "color": Color(0xFFFF4757),
    },
    {
      "titulo": "Noticias",
      "icono": Icons.article_rounded,
      "color": Color(0xFF8854D0),
    },
    {
      "titulo": "Acerca de",
      "icono": Icons.info_rounded,
      "color": Color(0xFF0FB9B1),
    },
  ];

  void _navegar(BuildContext context, int index) {
    late final Widget page;
    switch (index) {
      case 0:
        page = const GenderPage();
        break;
      case 1:
        page = const AgePage();
        break;
      case 2:
        page = const UniversitiesPage();
        break;
      case 3:
        page = const WeatherPage();
        break;
      case 4:
        page = const PokemonPage();
        break;
      case 5:
        page = const WordpressPage();
        break;
      case 6:
      default:
        page = const AboutPage();
        break;
    }

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, animation, __) => page,
        transitionsBuilder: (_, animation, __, child) {
          final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.05),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFF3F5FB),
      appBar: AppBar(
        title: const Text(
          "Toolbox App",
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: .3),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4F8EF7), Color(0xFFF3F5FB)],
            stops: [0.0, 0.35],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),

              // ----- Imagen destacada -----
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                height: 190,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.18),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        "assets/images/toolbox.jpg",
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0),
                              Colors.black.withOpacity(.45),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        bottom: 16,
                        right: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Caja de Herramientas",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Seleccione una herramienta",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // ----- Grid de herramientas -----
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3F5FB),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(0),
                      topRight: Radius.circular(0),
                    ),
                  ),
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: _herramientas.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final item = _herramientas[index];
                      final Color color = item["color"] as Color;

                      return _ToolCard(
                        titulo: item["titulo"] as String,
                        icono: item["icono"] as IconData,
                        color: color,
                        onTap: () => _navegar(context, index),
                      );
                    },
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                color: const Color(0xFFF3F5FB),
                child: Center(
                  child: Text(
                    "Proyecto Final Flutter • 2026",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolCard extends StatefulWidget {
  final String titulo;
  final IconData icono;
  final Color color;
  final VoidCallback onTap;

  const _ToolCard({
    required this.titulo,
    required this.icono,
    required this.color,
    required this.onTap,
  });

  @override
  State<_ToolCard> createState() => _ToolCardState();
}

class _ToolCardState extends State<_ToolCard> {
  double _scale = 1.0;

  void _setScale(double value) => setState(() => _scale = value);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _setScale(0.95),
      onTapUp: (_) => _setScale(1.0),
      onTapCancel: () => _setScale(1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              colors: [
                widget.color.withOpacity(.85),
                widget.color,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(.35),
                blurRadius: 14,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.icono,
                  color: widget.color,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  widget.titulo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}