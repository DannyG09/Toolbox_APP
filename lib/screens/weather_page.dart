import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {

  String temperatura = "";
  String clima = "";
  String fecha = "";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    obtenerClima();
  }

  Future<void> obtenerClima() async {

    final url = Uri.parse(
        "https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current=temperature_2m,weather_code"
    );

    final response = await http.get(url);

    if(response.statusCode==200){

      final data = jsonDecode(response.body);

      final current = data["current"];

      setState(() {

        temperatura="${current["temperature_2m"]} °C";
        fecha=current["time"];

        clima=traducir(current["weather_code"]);

        loading=false;

      });

    }

  }

  String traducir(int code){

    switch(code){

      case 0:
        return "Soleado";

      case 1:
      case 2:
        return "Parcialmente Nublado";

      case 3:
        return "Nublado";

      case 45:
      case 48:
        return "Neblina";

      case 51:
      case 53:
      case 55:
        return "Llovizna";

      case 61:
      case 63:
      case 65:
        return "Lluvia";

      case 71:
      case 73:
      case 75:
        return "Nieve";

      case 95:
        return "Tormenta";

      default:
        return "No disponible";

    }

  }

  IconData icono(){

    if(clima.contains("Soleado")){

      return Icons.wb_sunny;

    }

    if(clima.contains("Nublado")){

      return Icons.cloud;

    }

    if(clima.contains("Lluvia")){

      return Icons.thunderstorm;

    }

    return Icons.cloud_queue;

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Clima en RD"),
      ),

      body: Center(

        child: loading

            ? const CircularProgressIndicator()

            : Card(

          elevation:8,

          margin: const EdgeInsets.all(20),

          child: Padding(

            padding: const EdgeInsets.all(25),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                const Text(

                  "Santo Domingo",

                  style: TextStyle(

                    fontSize:28,
                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height:20),

                Icon(

                  icono(),

                  size:120,
                  color: Colors.orange,

                ),

                const SizedBox(height:20),

                Text(

                  temperatura,

                  style: const TextStyle(

                    fontSize:40,
                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height:15),

                Text(

                  clima,

                  style: const TextStyle(

                    fontSize:24,

                  ),

                ),

                const SizedBox(height:15),

                Text(

                  fecha,

                  style: const TextStyle(

                    fontSize:18,

                  ),

                ),

              ],

            ),

          ),

        ),

      ),

    );

  }

}