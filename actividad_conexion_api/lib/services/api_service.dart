import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String url = "http://127.0.0.1:8000/api/login";
  static const String registerUrl = "http://127.0.0.1:8000/api/register";

  static Future<bool> login(String usuario, String password) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"usuario": usuario, "password": password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["success"] == true) {
        return true;
      }
    }

    return false;
  }

  static Future<bool> register(String usuario, String password) async {
    final response = await http.post(
      Uri.parse(registerUrl),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({"usuario": usuario, "password": password}),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["success"] == true) {
        return true;
      }
    }

    return false;
  }
}
