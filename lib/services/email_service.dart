import 'package:http/http.dart' as http;
import 'dart:convert';

class EmailService {
  static Future<bool> sendRegistrationForm({
    required String tipoUsuario,
    required String nombre,
    required String tipoIdentificacion,
    required String numeroIdentificacion,
    required String email,
    required String celular,
    required String? telefono,
    required String? nombreEmpresa,
    required String? nitRut,
    required String descripcionNecesidad,
  }) async {
    try {
      print('🚀 Iniciando envío del formulario...');
      
      final response = await http.post(
        Uri.parse('https://formsubmit.co/ajax/nnovaweb.mail@gmail.com'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json'
        },
        body: json.encode({
          '_subject': '🚀 NUEVA SOLICITUD DE SERVICIO - NNOVAWEB',
          '_captcha': 'false',
          '_template': 'table',
          'Tipo de Usuario': tipoUsuario,
          'Nombre Completo': nombre,
          'Tipo de Identificación': tipoIdentificacion,
          'Número de Identificación': numeroIdentificacion,
          'Correo Electrónico': email,
          'Celular': celular,
          'Teléfono': telefono ?? 'No proporcionado',
          'Empresa/Entidad': nombreEmpresa ?? 'No aplica',
          'NIT/RUT': nitRut ?? 'No aplica',
          'Descripción del Servicio': descripcionNecesidad,
          'Fecha': DateTime.now().toString(),
        }),
      );

      print('📨 Respuesta: ${response.statusCode}');
      print('📨 Body: ${response.body}');
      
      // VERIFICACIÓN CORREGIDA
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        bool success = responseData['success'] == true || responseData['success'] == 'true';
        
        if (success) {
          print('✅ ✅ ✅ FORMULARIO ENVIADO EXITOSAMENTE');
          return true;
        }
      }
      
      print('❌ Error en el envío');
      return false;
      
    } catch (e) {
      print('❌ Error: $e');
      return false;
    }
  }
}