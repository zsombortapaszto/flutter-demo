import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "https://jsonplaceholder.typicode.com";

  static Future<List<dynamic>> fetchExternalUsers() async {
    final url = Uri.parse(baseUrl + "/users");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("API hívás hibára futott");
    }
  }
}
