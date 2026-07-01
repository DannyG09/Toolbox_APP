import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {

  final controller = TextEditingController(text: "pikachu");

  final AudioPlayer player = AudioPlayer();

  bool loading = false;

  Map<String,dynamic>? pokemon;

  Future<void> buscarPokemon() async{

    if(controller.text.isEmpty) return;

    setState(() {
      loading=true;
    });

    final url=Uri.parse(
      "https://pokeapi.co/api/v2/pokemon/${controller.text.toLowerCase()}",
    );

    final response=await http.get(url);

    if(response.statusCode==200){

      pokemon=jsonDecode(response.body);

    }else{

      pokemon=null;

      if(mounted){

        ScaffoldMessenger.of(context).showSnackBar(

          const SnackBar(
            content: Text("Pokémon no encontrado"),
          ),

        );

      }

    }

    setState(() {
      loading=false;
    });

  }

  Future<void> reproducir() async{

    if(pokemon==null) return;

    final sonido=pokemon!["cries"]["latest"];

    await player.play(
      UrlSource(sonido),
    );

  }

  @override
  void initState() {
    super.initState();
    buscarPokemon();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Pokédex"),
        centerTitle: true,
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(

              controller: controller,

              decoration: InputDecoration(

                labelText: "Nombre del Pokémon",

                prefixIcon: const Icon(Icons.catching_pokemon),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

              ),

            ),

            const SizedBox(height:15),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton.icon(

                icon: const Icon(Icons.search),

                label: const Text("Buscar"),

                onPressed: buscarPokemon,

              ),

            ),

            const SizedBox(height:20),

            if(loading)

              const CircularProgressIndicator(),

            if(!loading && pokemon!=null)

              Expanded(

                child: SingleChildScrollView(

                  child: Card(

                    elevation:10,

                    shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(20),

                    ),

                    child: Padding(

                      padding: const EdgeInsets.all(20),

                      child: Column(

                        children: [

                          Image.network(

                            pokemon!["sprites"]["other"]["official-artwork"]["front_default"],

                            height:220,

                          ),

                          const SizedBox(height:15),

                          Text(

                            pokemon!["name"].toString().toUpperCase(),

                            style: const TextStyle(

                              fontSize:30,
                              fontWeight: FontWeight.bold,

                            ),

                          ),

                          const Divider(),

                          ListTile(

                            leading: const Icon(Icons.star,color: Colors.amber),

                            title: const Text("Experiencia Base"),

                            trailing: Text(

                              pokemon!["base_experience"].toString(),

                            ),

                          ),

                          const Divider(),

                          const Align(

                            alignment: Alignment.centerLeft,

                            child: Text(

                              "Habilidades",

                              style: TextStyle(

                                fontSize:20,
                                fontWeight: FontWeight.bold,

                              ),

                            ),

                          ),

                          const SizedBox(height:10),

                          ...pokemon!["abilities"].map<Widget>((a){

                            return Card(

                              color: Colors.blue.shade50,

                              child: ListTile(

                                leading: const Icon(Icons.flash_on),

                                title: Text(

                                  a["ability"]["name"],

                                ),

                              ),

                            );

                          }).toList(),

                          const SizedBox(height:20),

                          SizedBox(

                            width: double.infinity,

                            child: ElevatedButton.icon(

                              icon: const Icon(Icons.volume_up),

                              label: const Text("Escuchar sonido"),

                              onPressed: reproducir,

                            ),

                          ),

                        ],

                      ),

                    ),

                  ),

                ),

              ),

          ],

        ),

      ),

    );

  }

}