import 'dart:convert';
import 'package:http/http.dart' as http;

const baseUrl = "https://flutter-project-formative.onrender.com";

class AuthService {
  static Future<Map<String, dynamic>?> login(String email, String password) async {
  try {
    print('🔐 Intentando login con: $email');
    
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    print('🔐 Login Response Status: ${response.statusCode}');
    print('🔐 Login Response Body: ${response.body}');

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      
      if (responseData['status'] == 'OK') {
        final userData = responseData['data']['user'];
        final userRole = userData['rol']?['name'] ?? '';
        
        // VERIFICACIÓN DE ROLES - ACTUALIZADO
        if (userRole == 'Administradores') {
          return {
            'success': true,
            'message': 'Login exitoso como Administrador',
            'data': {
              'user': userData
            }
          };
        } else if (userRole == 'Clientes') {
          return {
            'success': true,
            'message': 'Login exitoso como Cliente',
            'data': {
              'user': userData
            }
          };
        } else {
          throw Exception('Acceso denegado. Tu rol "$userRole" no tiene permisos para acceder al sistema.');
        }
      } else {
        throw Exception(responseData['message'] ?? 'Error en el login');
      }
    } else if (response.statusCode == 401) {
      throw Exception('Credenciales incorrectas. Verifica tu email y contraseña.');
    } else if (response.statusCode == 400) {
      throw Exception('Datos incompletos. Por favor llena todos los campos.');
    } else {
      final errorData = jsonDecode(response.body);
      throw Exception(errorData['message'] ?? 'Error del servidor: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Error en login: $e');
    if (e.toString().contains('Connection') || e.toString().contains('Network')) {
      throw Exception('Error de conexión. Verifica tu internet e intenta nuevamente.');
    }
    throw Exception(e.toString().replaceAll('Exception: ', ''));
  }
}
  }
