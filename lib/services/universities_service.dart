import 'dart:convert';
import 'package:http/http.dart' as http;

class UniversitiesService {
  static Future<List> buscar(String country) async {
    final url = Uri.parse(
      "https://adamix.net/proxy.php?country=$country",
    );

    final response = await http.get(url);

    return jsonDecode(response.body);
  }
}