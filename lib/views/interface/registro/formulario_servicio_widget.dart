import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/services/email_service.dart';
import 'package:nnovaweb_app/views/interface/iniciarsesion/iniciar_sesion_widget.dart';

class FormularioServicioWidget extends StatefulWidget {
  const FormularioServicioWidget({super.key});

  @override
  State<FormularioServicioWidget> createState() => _FormularioServicioWidgetState();
}

class _FormularioServicioWidgetState extends State<FormularioServicioWidget> {
  
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _numeroIdentificacionController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _celularController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _nombreEmpresaController = TextEditingController();
  final TextEditingController _nitRutController = TextEditingController();
  final TextEditingController _descripcionNecesidadController = TextEditingController();

  final FocusNode _nombreFocusNode = FocusNode();
  final FocusNode _numeroIdentificacionFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _celularFocusNode = FocusNode();
  final FocusNode _telefonoFocusNode = FocusNode();
  final FocusNode _nombreEmpresaFocusNode = FocusNode();
  final FocusNode _nitRutFocusNode = FocusNode();
  final FocusNode _descripcionNecesidadFocusNode = FocusNode();

  
  String? _tipoUsuarioValue;
  String? _tipoIdentificacionValue;

  
  final List<String> _tipoUsuarioOptions = [
    'Seleccione...',
    'Persona Natural',
    'Persona Jurídica'
  ];

  final List<String> _tipoIdentificacionOptions = [
    'Seleccione...',
    'Cédula de Ciudadanía',
    'Tarjeta de Identidad',
    'Cédula Extranjería',
    'Pasaporte',
    'NIT'
  ];

  bool _isSending = false; 

  @override
  void dispose() {
   
    _nombreController.dispose();
    _numeroIdentificacionController.dispose();
    _emailController.dispose();
    _celularController.dispose();
    _telefonoController.dispose();
    _nombreEmpresaController.dispose();
    _nitRutController.dispose();
    _descripcionNecesidadController.dispose();

    
    _nombreFocusNode.dispose();
    _numeroIdentificacionFocusNode.dispose();
    _emailFocusNode.dispose();
    _celularFocusNode.dispose();
    _telefonoFocusNode.dispose();
    _nombreEmpresaFocusNode.dispose();
    _nitRutFocusNode.dispose();
    _descripcionNecesidadFocusNode.dispose();
    
    super.dispose();
  }

  void _enviarFormulario() async {
   
    if (_tipoUsuarioValue == null || _tipoUsuarioValue == 'Seleccione...') {
      Get.snackbar(
        'Error',
        'Por favor seleccione el tipo de usuario',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_tipoIdentificacionValue == null || _tipoIdentificacionValue == 'Seleccione...') {
      Get.snackbar(
        'Error',
        'Por favor seleccione el tipo de identificación',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_nombreController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Por favor ingrese el nombre',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_numeroIdentificacionController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Por favor ingrese el número de identificación',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Por favor ingrese el correo electrónico',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_celularController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Por favor ingrese el número de celular',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (_descripcionNecesidadController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Por favor ingrese la descripción de la necesidad',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    
    setState(() {
      _isSending = true;
    });

    try {
      // Enviar el formulario por correo
      final success = await EmailService.sendRegistrationForm(
        tipoUsuario: _tipoUsuarioValue!,
        nombre: _nombreController.text.trim(),
        tipoIdentificacion: _tipoIdentificacionValue!,
        numeroIdentificacion: _numeroIdentificacionController.text.trim(),
        email: _emailController.text.trim(),
        celular: _celularController.text.trim(),
        telefono: _telefonoController.text.trim().isEmpty ? null : _telefonoController.text.trim(),
        nombreEmpresa: _nombreEmpresaController.text.trim().isEmpty ? null : _nombreEmpresaController.text.trim(),
        nitRut: _nitRutController.text.trim().isEmpty ? null : _nitRutController.text.trim(),
        descripcionNecesidad: _descripcionNecesidadController.text.trim(),
      );

      setState(() {
        _isSending = false;
      });

      if (success) {
        Get.snackbar(
          '✅ Solicitud Enviada',
          'Tu solicitud ha sido enviada correctamente. Nos pondremos en contacto contigo pronto.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFF2ED305),
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
        );

        // Limpiar el formulario después del envío exitoso
        _limpiarFormulario();
        
        // Redirigir después de un tiempo
        Future.delayed(const Duration(seconds: 3), () {
          Get.offAll(() => const IniciarSesionWidget());
        });

      } else {
        Get.snackbar(
          '❌ Error',
          'No se pudo enviar la solicitud. Por favor, inténtalo de nuevo.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }

    } catch (e) {
      setState(() {
        _isSending = false;
      });
      
      Get.snackbar(
        '❌ Error',
        'Ocurrió un error inesperado: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Método para limpiar el formulario
  void _limpiarFormulario() {
    _nombreController.clear();
    _numeroIdentificacionController.clear();
    _emailController.clear();
    _celularController.clear();
    _telefonoController.clear();
    _nombreEmpresaController.clear();
    _nitRutController.clear();
    _descripcionNecesidadController.clear();
    setState(() {
      _tipoUsuarioValue = null;
      _tipoIdentificacionValue = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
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
                    colors: [Color(0xFF2ED305), Color(0xFF08003F)],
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
                      const SizedBox(height: 40),
                      // Logo Sennova
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/images/logo-colores.png',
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
                                maxWidth: 500,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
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
                                        'Solicitud de Servicio',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.workSans(
                                          fontSize: 27,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        'Información requerida para la solicitud de tu servicio en Sennovalab',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.workSans(
                                          fontSize: 14,
                                          color: Colors.grey[700],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      
                                      
                                      _buildDropdown(
                                        value: _tipoUsuarioValue,
                                        items: _tipoUsuarioOptions,
                                        label: 'Tipo de usuario',
                                        onChanged: (value) {
                                          setState(() {
                                            _tipoUsuarioValue = value;
                                          });
                                        },
                                        isRequired: true,
                                      ),
                                      const SizedBox(height: 20),
                                      
                                      
                                      _buildTextField(
                                        controller: _nombreController,
                                        focusNode: _nombreFocusNode,
                                        label: 'Nombre de quien realiza la solicitud del servicio',
                                        isRequired: true,
                                      ),
                                      const SizedBox(height: 20),
                                      
                                      
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: _buildDropdown(
                                              value: _tipoIdentificacionValue,
                                              items: _tipoIdentificacionOptions,
                                              label: 'Tipo de Identificación',
                                              onChanged: (value) {
                                                setState(() {
                                                  _tipoIdentificacionValue = value;
                                                });
                                              },
                                              isRequired: true,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            flex: 1,
                                            child: _buildTextField(
                                              controller: _numeroIdentificacionController,
                                              focusNode: _numeroIdentificacionFocusNode,
                                              label: 'No. Identificación',
                                              isRequired: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 20),
                                      
                                     
                                      _buildTextField(
                                        controller: _emailController,
                                        focusNode: _emailFocusNode,
                                        label: 'Correo electrónico',
                                        keyboardType: TextInputType.emailAddress,
                                        isRequired: true,
                                      ),
                                      const SizedBox(height: 20),
                                      
                                   
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: _buildTextField(
                                              controller: _celularController,
                                              focusNode: _celularFocusNode,
                                              label: 'Celular',
                                              keyboardType: TextInputType.phone,
                                              isRequired: true,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            flex: 1,
                                            child: _buildTextField(
                                              controller: _telefonoController,
                                              focusNode: _telefonoFocusNode,
                                              label: 'Teléfono',
                                              keyboardType: TextInputType.phone,
                                              isRequired: false,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 20),
                                      
                                    
                                      _buildTextField(
                                        controller: _nombreEmpresaController,
                                        focusNode: _nombreEmpresaFocusNode,
                                        label: 'Nombre Empresa / Entidad (personas jurídicas)',
                                        isRequired: false,
                                      ),
                                      const SizedBox(height: 20),
                                      
                                      
                                      _buildTextField(
                                        controller: _nitRutController,
                                        focusNode: _nitRutFocusNode,
                                        label: 'NIT/RUT',
                                        isRequired: false,
                                      ),
                                      const SizedBox(height: 20),
                                      
                                     
                                      _buildDescripcionField(),
                                      const SizedBox(height: 30),
                                      
                                     
                                      Padding(
                                        padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                                        child: ElevatedButton(
                                          onPressed: _isSending ? null : _enviarFormulario,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: _isSending 
                                                ? Colors.grey 
                                                : const Color(0xFF08003F),
                                            foregroundColor: Colors.white,
                                            minimumSize: const Size(double.infinity, 56),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            elevation: 3,
                                          ),
                                          child: _isSending
                                              ? const Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    SizedBox(
                                                      width: 20,
                                                      height: 20,
                                                      child: CircularProgressIndicator(
                                                        strokeWidth: 2,
                                                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                                      ),
                                                    ),
                                                    SizedBox(width: 12),
                                                    Text('ENVIANDO...'),
                                                  ],
                                                )
                                              : Text(
                                                  'ENVIAR SOLICITUD',
                                                  style: GoogleFonts.workSans(
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.white,
                                                    fontSize: 16,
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
                                          onTap: _isSending 
                                              ? null 
                                              : () {
                                                  Get.to(() => const IniciarSesionWidget());
                                                },
                                          child: RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: '¿Ya tienes una cuenta?  ',
                                                  style: GoogleFonts.workSans(
                                                    color: _isSending ? Colors.grey : Colors.black,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: 'Inicia Sesión',
                                                  style: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w600,
                                                    color: _isSending 
                                                        ? Colors.grey 
                                                        : const Color(0xFF08003F),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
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
                      const SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Text(
                          'SENNOVALAB | NnovaWeb',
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

  Widget _buildTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label${isRequired ? ' *' : ''}',
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          child: TextFormField(
            controller: controller,
            focusNode: focusNode,
            autofocus: false,
            obscureText: false,
            keyboardType: keyboardType,
            enabled: !_isSending, // Deshabilitar campos durante envío
            decoration: InputDecoration(
              hintText: 'Ingrese $label',
              hintStyle: GoogleFonts.workSans(
                color: Colors.grey[500],
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.grey[400]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color(0xFF08003F),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.red[400]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.red[400]!,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: _isSending ? Colors.grey[200] : Colors.grey[50],
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w500,
              color: Colors.black,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required String label,
    required Function(String?) onChanged,
    bool isRequired = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label${isRequired ? ' *' : ''}',
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: _isSending ? Colors.grey[200] : Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Colors.grey[400]!,
              width: 1.5,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF08003F)),
              iconSize: 24,
              elevation: 16,
              style: GoogleFonts.workSans(
                fontWeight: FontWeight.w500,
                color: Colors.black,
                fontSize: 14,
              ),
              onChanged: _isSending ? null : onChanged,
              items: items.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(value),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescripcionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Descripción de la necesidad del servicio *',
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.w500,
            color: Colors.black87,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          child: TextFormField(
            controller: _descripcionNecesidadController,
            focusNode: _descripcionNecesidadFocusNode,
            autofocus: false,
            obscureText: false,
            keyboardType: TextInputType.multiline,
            maxLines: 5,
            enabled: !_isSending, 
            decoration: InputDecoration(
              hintText: 'Describa detalladamente la necesidad del servicio...',
              hintStyle: GoogleFonts.workSans(
                color: Colors.grey[500],
              ),
              alignLabelWithHint: true,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.grey[400]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color(0xFF08003F),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.red[400]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.red[400]!,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              filled: true,
              fillColor: _isSending ? Colors.grey[200] : Colors.grey[50],
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
            ),
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w500,
              color: Colors.black,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}