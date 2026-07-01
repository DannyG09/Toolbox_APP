import 'dart:convert';
import 'package:http/http.dart' as http;

class AgeService {

  static Future<Map<String, dynamic>> getAge(String name) async {

    final url = Uri.parse(
      "https://api.agify.io/?name=$name",
    );

    final response = await http.get(url);

    return jsonDecode(response.body);
  }

}