import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/services/auth_service.dart';
import 'package:nnovaweb_app/controllers/app_controller.dart';
import 'package:nnovaweb_app/views/interface/iniciarsesion/welcome_widget.dart';
import 'package:nnovaweb_app/views/interface/registro/formulario_servicio_widget.dart';
import 'package:nnovaweb_app/views/interface/viewcliente/customer_widget.dart';

class IniciarSesionWidget extends StatefulWidget {
  const IniciarSesionWidget({super.key});

  @override
  State<IniciarSesionWidget> createState() => _IniciarSesionWidgetState();
}

class _IniciarSesionWidgetState extends State<IniciarSesionWidget> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final AppController appController = Get.find<AppController>();
  
  bool _isLoading = false;
  String _errorMessage = '';

Future<void> _login() async {
  if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
    setState(() {
      _errorMessage = 'Por favor completa todos los campos';
    });
    return;
  }

  if (!_emailController.text.contains('@')) {
    setState(() {
      _errorMessage = 'Por favor ingresa un email válido';
    });
    return;
  }

  setState(() {
    _isLoading = true;
    _errorMessage = '';
  });

  try {
    print('🚀 Iniciando proceso de login...');
    
    final loginResponse = await AuthService.login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    if (loginResponse != null && loginResponse['success'] == true) {
      final userData = loginResponse['data']['user'];
      
      print('✅ Login exitoso, datos recibidos:');
      print('   - ID: ${userData['id']}');
      print('   - Email: ${userData['email']}');
      print('   - Nombre: ${userData['name']}');
      print('   - Rol: ${userData['rol']?['name']}');
      
      // Guardar datos de usuario en el controlador
      appController.loginUser(userData);
      
      // VERIFICAR ROL Y REDIRIGIR SEGÚN CORRESPONDA
      final userRole = userData['rol']?['name'] ?? '';
      
      if (userRole == 'Administradores') {
        print('🎉 Usuario es administrador, navegando al dashboard...');
        Get.offAll(() => const WelcomeWidget());
        
        Get.snackbar(
          '¡Bienvenido!',
          'Has iniciado sesión como Administrador',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      } else if (userRole == 'Clientes') {
        print('🎉 Usuario es cliente, navegando a vista cliente...');
        Get.offAll(() => const CustomerWidget());
        
        Get.snackbar(
          '¡Bienvenido!',
          'Has iniciado sesión como Cliente',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      } else {
        setState(() {
          _errorMessage = 'Error de permisos. Contacta al administrador.';
        });
      }
    } else {
      setState(() {
        _errorMessage = loginResponse?['message'] ?? 'Error desconocido en el login';
      });
    }
  } catch (e) {
    print('❌ Error en login: $e');
    String errorMessage = e.toString().replaceAll('Exception: ', '');
    
    if (errorMessage.contains('Acceso denegado')) {
      _errorMessage = errorMessage;
    } else if (errorMessage.contains('Credenciales incorrectas')) {
      _errorMessage = 'Email o contraseña incorrectos. Verifica tus datos.';
    } else if (errorMessage.contains('conexión') || errorMessage.contains('internet')) {
      _errorMessage = 'Error de conexión. Verifica tu internet e intenta nuevamente.';
    } else {
      _errorMessage = 'Error: $errorMessage';
    }
    
    setState(() {
      _errorMessage = _errorMessage;
    });
  } finally {
    setState(() {
      _isLoading = false;
    });
  }
}
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        body: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              flex: 6,
              child: Container(
                width: 100,
                height: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF5498FF), Color(0xFF08003F)],
                    stops: [0, 1],
                    begin: AlignmentDirectional(0.87, -1),
                    end: AlignmentDirectional(-0.87, 1),
                  ),
                ),
                alignment: const AlignmentDirectional(0, -1),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const SizedBox(height: 150),
                      
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/images/logo-sennova-blanco.png',
                          width: 102.56,
                          height: 109.4,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          const SizedBox(height: 30),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Container(
                              width: double.infinity,
                              constraints: const BoxConstraints(
                                maxWidth: 400,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.background,
                                boxShadow: const [
                                  BoxShadow(
                                    blurRadius: 4,
                                    color: Color(0x33000000),
                                    offset: Offset(0, 2),
                                  )
                                ],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Align(
                                alignment: const AlignmentDirectional(0, 0),
                                child: Padding(
                                  padding: const EdgeInsets.all(32),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      const SizedBox(height: 10),
                                      Text(
                                        'Iniciar Sesión',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.workSans(
                                          fontSize: 27,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Container(
                                        constraints: const BoxConstraints(
                                          maxHeight: 290,
                                        ),
                                        decoration: const BoxDecoration(),
                                        child: ListView(
                                          padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                                          shrinkWrap: true,
                                          scrollDirection: Axis.vertical,
                                          children: [
                                            // Campo de email
                                            Padding(
                                              padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                                              child: Container(
                                                width: double.infinity,
                                                child: TextFormField(
                                                  controller: _emailController,
                                                  focusNode: _emailFocusNode,
                                                  autofocus: true,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    labelText: 'Email',
                                                    labelStyle: GoogleFonts.workSans(
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                    enabledBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Theme.of(context).colorScheme.background,
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    focusedBorder: OutlineInputBorder(
                                                      borderSide: const BorderSide(
                                                        color: Color(0xFF08003F),
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    errorBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Theme.of(context).colorScheme.error,
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    focusedErrorBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Theme.of(context).colorScheme.error,
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    filled: true,
                                                    fillColor: Theme.of(context).colorScheme.background,
                                                  ),
                                                  style: GoogleFonts.workSans(
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  keyboardType: TextInputType.emailAddress,
                                                ),
                                              ),
                                            ),
                                           
                                            Padding(
                                              padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                                              child: Container(
                                                width: double.infinity,
                                                child: TextFormField(
                                                  controller: _passwordController,
                                                  focusNode: _passwordFocusNode,
                                                  autofocus: false,
                                                  obscureText: true,
                                                  decoration: InputDecoration(
                                                    labelText: 'Contraseña',
                                                    labelStyle: GoogleFonts.workSans(
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                    enabledBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Theme.of(context).colorScheme.background,
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    focusedBorder: OutlineInputBorder(
                                                      borderSide: const BorderSide(
                                                        color: Color(0xFF08003F),
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    errorBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Theme.of(context).colorScheme.error,
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    focusedErrorBorder: OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Theme.of(context).colorScheme.error,
                                                        width: 2,
                                                      ),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    filled: true,
                                                    fillColor: Theme.of(context).colorScheme.background,
                                                  ),
                                                  style: GoogleFonts.workSans(
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  keyboardType: TextInputType.visiblePassword,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      
                                      // Mostrar mensaje de error
                                      if (_errorMessage.isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.red[50],
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.red),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(12),
                                              child: Row(
                                                children: [
                                                  Icon(Icons.error_outline, color: Colors.red, size: 20),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Text(
                                                      _errorMessage,
                                                      style: GoogleFonts.workSans(
                                                        color: Colors.red,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          // Botón de login
                                          Padding(
                                            padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                                            child: ElevatedButton(
                                              onPressed: _isLoading ? null : _login,
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: const Color(0xFF08003F),
                                                foregroundColor: Colors.white,
                                                minimumSize: const Size(double.infinity, 44),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                elevation: 3,
                                              ),
                                              child: _isLoading
                                                  ? const SizedBox(
                                                      width: 20,
                                                      height: 20,
                                                      child: CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                                      ),
                                                    )
                                                  : Text(
                                                      'Iniciar Sesión',
                                                      style: GoogleFonts.workSans(
                                                        fontWeight: FontWeight.w600,
                                                        color: Colors.white,
                                                        shadows: const [
                                                          Shadow(
                                                            color: Colors.black54,
                                                            offset: Offset(2.0, 2.0),
                                                            blurRadius: 2.0,
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                          
                                         Padding(
                                                padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 0, 12),
                                                child: InkWell(
                                                  onTap: () {
                                                    Get.to(() => const FormularioServicioWidget());
                                                  },
                                                  child: RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text: '¿No tienes una cuenta?  ',
                                                          style: GoogleFonts.workSans(
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: 'Registrarse',
                                                          style: GoogleFonts.inter(
                                                            fontWeight: FontWeight.w600,
                                                            color: const Color(0xFF08003F),
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Footer
                      const SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Text(
                          'SENNOVALAB | NnovaWeb - Admin',
                          style: GoogleFonts.workSans(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}