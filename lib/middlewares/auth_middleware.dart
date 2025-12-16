import 'dart:convert';
import 'package:http/http.dart' as http;

const baseUrl = "https://flutter-project-formative.onrender.com";

class AuthService {
  static Future<Map<String, dynamic>?> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/v1/admin/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      print('🔐 Admin Login Response Status: ${response.statusCode}');
      print('🔐 Admin Login Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return responseData;
      } else if (response.statusCode == 401) {
        throw Exception('Credenciales incorrectas');
      } else if (response.statusCode == 403) {
        throw Exception('Acceso denegado. Solo administradores pueden acceder.');
      } else if (response.statusCode == 400) {
        throw Exception('Datos incompletos');
      } else {
        throw Exception('Error del servidor: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error en login: $e');
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<Map<String, dynamic>?> getUserProfile(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/v1/users/$userId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        return responseData["data"];
      } else {
        throw Exception('Error al obtener perfil de usuario');
      }
    } catch (e) {
      print('❌ Error al obtener perfil: $e');
      throw Exception('Error al obtener perfil de usuario');
    }
  }
}