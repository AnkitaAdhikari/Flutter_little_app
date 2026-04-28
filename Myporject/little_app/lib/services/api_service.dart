import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

   static const String baseUrl = "http://10.0.2.2:8081";

  // with ip address...
  // static const baseUrl = "http://192.168.0.3:8081";
  // 🔹 SIGNUP
  static Future<String?> signup({
    required String username,
    required String email,
    required String password,
    required String role,
  }) async {

    final response = await http.post(
      Uri.parse("$baseUrl/signup"),
      headers: {
        "Content-Type":"application/json"
      },
      body: jsonEncode({
        "username":username,
        "email":email,
        "password":password,
        "role":role
      }),
    );

    print("SIGNUP STATUS: ${response.statusCode}");
    print("SIGNUP BODY: ${response.body}");

    if(response.statusCode==200 ||
        response.statusCode==201){

      final data=jsonDecode(response.body);

      return data["token"]; // verify key name
    }

    return null;
  }


  // 🔹 VERIFY ACCOUNT
  static Future<bool> verifyAccount({
    required String email,
    required String code,
  }) async {

    final otp = int.tryParse(code);

    if(otp == null){
      return false;
    }

    final response = await http.post(
      Uri.parse("$baseUrl/verify"),
      headers:{
        "Content-Type":"application/json"
      },
      body: jsonEncode({
        "email": email,
        "code": otp
      }),
    );

    print(response.body);

    return response.statusCode == 200;
  }

  // 🔹 LOGIN
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      print("LOGIN RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is Map && data.containsKey("token")) {
          return data["token"];
        }

        return null;
      }

      return null;
    } catch (e) {
      print("LOGIN ERROR: $e");
      return null;
    }
  }
}