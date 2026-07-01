import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService{

  static Future<Map<String,dynamic>> obtener() async{

    final url=Uri.parse(
        "https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current=temperature_2m,weather_code");

    final response=await http.get(url);

    return jsonDecode(response.body);

  }

}