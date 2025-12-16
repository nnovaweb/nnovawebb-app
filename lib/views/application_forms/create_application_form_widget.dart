import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';

class CreateApplicationFormWidget extends StatefulWidget {
  const CreateApplicationFormWidget({super.key});

  @override
  State<CreateApplicationFormWidget> createState() => _CreateApplicationFormWidgetState();
}

class _CreateApplicationFormWidgetState extends State<CreateApplicationFormWidget> {
  final AppController appController = Get.find<AppController>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  
  // CORREGIDO: Solo Persona Natural y Persona Jurídica
  String _selectedUserType = 'Persona Natural';
  String _selectedIdentificationType = 'Cédula';
  int? _selectedTypeFormId;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadRequiredData();
  }

  Future<void> _loadRequiredData() async {
    try {
      if (appController.getListTypeForms.isEmpty) {
        await fetchTypeFormsAPI();
      }
    } catch (e) {
      print('❌ Error al cargar tipos de formulario: $e');
      _showErrorSnackbar('Error al cargar datos necesarios: $e');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _companyNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _createForm() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedTypeFormId == null) {
        _showErrorSnackbar('Por favor selecciona un tipo de formulario');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        // SOLUCIÓN: Usar un número más pequeño
        final phoneValue = _phoneController.text.trim();
        
        // Convertir a int solo si es un número válido y dentro del rango
        int? phoneInt;
        if (phoneValue.isNotEmpty) {
          try {
            final parsed = int.parse(phoneValue);
            // Verificar que esté dentro del rango de PostgreSQL integer
            if (parsed <= 2147483647) {
              phoneInt = parsed;
            } else {
              // Si es muy grande, usar un valor por defecto o mostrar error
              _showErrorSnackbar('El número de teléfono es demasiado grande. Usa un número más pequeño (máximo 10 dígitos).');
              setState(() { _isLoading = false; });
              return;
            }
          } catch (e) {
            _showErrorSnackbar('Número de teléfono inválido');
            setState(() { _isLoading = false; });
            return;
          }
        }

        final formData = {
          "userType": _selectedUserType,
          "name": _nameController.text.trim(),
          "identificationType": _selectedIdentificationType,
          "email": _emailController.text.trim(),
          "phone": phoneInt ?? 0, // Usar 0 como valor por defecto si es nulo
          "companyName": _companyNameController.text.trim(),
          "description": _descriptionController.text.trim(),
          "fkIdTypeForms": _selectedTypeFormId,
        };

        print('📤 Enviando datos de formulario: $formData');

        final success = await createApplicationFormAPI(formData);
        
        if (success) {
          await fetchApplicationFormsAPI();
          Get.back();
          _showSuccessSnackbar('Formulario de aplicación creado correctamente');
        } else {
          _showErrorSnackbar('Fallo al crear el formulario. Revisa que todos los datos sean correctos.');
        }
      } catch (e) {
        print('❌ Error al crear formulario: $e');
        _showErrorSnackbar('Error de conexión: $e');
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: '$label *',
          labelStyle: GoogleFonts.workSans(
            color: const Color(0xFF08003F),
          ),
          prefixIcon: Icon(icon),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.grey,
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
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            hint: Text(
              'Selecciona $label',
              style: GoogleFonts.workSans(
                color: Colors.grey[600],
              ),
            ),
            items: items.map<DropdownMenuItem<String>>((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: GoogleFonts.workSans(
                    color: const Color(0xFF08003F),
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  Widget _buildTypeFormDropdown() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: 'Tipo de Formulario *',
          labelStyle: GoogleFonts.workSans(
            color: const Color(0xFF08003F),
          ),
          prefixIcon: const Icon(Icons.assignment),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.grey,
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
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
        ),
        child: Obx(() {
          final typeForms = appController.getListTypeForms;
          if (typeForms.isEmpty) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'Cargando tipos de formulario...',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }
          return DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: _selectedTypeFormId,
              isExpanded: true,
              hint: Text(
                'Selecciona un tipo de formulario',
                style: GoogleFonts.workSans(
                  color: Colors.grey[600],
                ),
              ),
              items: typeForms.map<DropdownMenuItem<int>>((typeForm) {
                String description = typeForm['description'] ?? 'Sin descripción';
                String displayText = description.length > 30 
                    ? '${description.substring(0, 30)}...' 
                    : description;
                return DropdownMenuItem<int>(
                  value: typeForm['id'],
                  child: Text(
                    displayText,
                    style: GoogleFonts.workSans(
                      color: const Color(0xFF08003F),
                    ),
                  ),
                );
              }).toList(),
              onChanged: (int? newValue) {
                setState(() {
                  _selectedTypeFormId = newValue;
                });
              },
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool isRequired = true,
    String? Function(String?)? customValidator,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: isRequired ? '$label *' : label,
          labelStyle: GoogleFonts.workSans(
            color: const Color(0xFF08003F),
          ),
          hintText: isRequired ? 'Ingresa $label' : 'Opcional',
          hintStyle: GoogleFonts.workSans(
            color: Colors.grey[600],
          ),
          prefixIcon: Icon(icon),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.grey,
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
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
        ),
        style: GoogleFonts.workSans(
          color: const Color(0xFF08003F),
        ),
        cursorColor: const Color(0xFF08003F),
        validator: customValidator ?? (isRequired ? (value) {
          if (value == null || value.isEmpty) {
            return 'Este campo es obligatorio';
          }
          if (label.toLowerCase().contains('email') && !_isValidEmail(value)) {
            return 'Ingresa un email válido';
          }
          if (label.toLowerCase().contains('teléfono') && !_isValidPhone(value)) {
            return 'Ingresa un teléfono válido (solo números, máximo 10 dígitos)';
          }
          return null;
        } : null),
      ),
    );
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    // Validar que sea solo números y tenga máximo 10 dígitos
    final phoneRegex = RegExp(r'^[0-9]{7,10}$');
    return phoneRegex.hasMatch(phone);
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 5),
    );
  }

  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'Éxito',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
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
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF08003F),
              size: 24,
            ),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Crear Formulario de Aplicación',
            style: GoogleFonts.workSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF08003F),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 12, 8),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF08003F),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
          centerTitle: false,
          elevation: 0,
        ),
        body: SafeArea(
          top: true,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Align(
                          alignment: const AlignmentDirectional(0, -1),
                          child: Container(
                            constraints: const BoxConstraints(
                              maxWidth: 770,
                            ),
                            decoration: const BoxDecoration(),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // CORREGIDO: Solo Persona Natural y Persona Jurídica
                                  _buildDropdownField(
                                    label: 'Tipo de Usuario',
                                    value: _selectedUserType,
                                    items: ['Persona Natural', 'Persona Jurídica'], // SOLO ESTAS DOS OPCIONES
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        setState(() {
                                          _selectedUserType = newValue;
                                        });
                                      }
                                    },
                                    icon: Icons.person,
                                  ),
                                  
                                  _buildTextField(
                                    controller: _nameController,
                                    label: 'Nombre Completo',
                                    icon: Icons.person_outline,
                                  ),
                                  
                                  _buildDropdownField(
                                    label: 'Tipo de Identificación',
                                    value: _selectedIdentificationType,
                                    items: ['Cédula', 'Pasaporte', 'Cédula Extranjería', 'Tarjeta Identidad'],
                                    onChanged: (String? newValue) {
                                      if (newValue != null) {
                                        setState(() {
                                          _selectedIdentificationType = newValue;
                                        });
                                      }
                                    },
                                    icon: Icons.badge,
                                  ),
                                  
                                  _buildTextField(
                                    controller: _emailController,
                                    label: 'Email',
                                    icon: Icons.email,
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                  
                                  _buildTextField(
                                    controller: _phoneController,
                                    label: 'Teléfono',
                                    icon: Icons.phone,
                                    keyboardType: TextInputType.phone,
                                    customValidator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'El teléfono es obligatorio';
                                      }
                                      if (!RegExp(r'^[0-9]{7,10}$').hasMatch(value)) {
                                        return 'Ingresa solo números (7-10 dígitos)';
                                      }
                                      // Validar que no sea mayor a 2147483647
                                      try {
                                        final parsed = int.parse(value);
                                        if (parsed > 2147483647) {
                                          return 'El número es demasiado grande. Usa un número más pequeño.';
                                        }
                                      } catch (e) {
                                        return 'Número de teléfono inválido';
                                      }
                                      return null;
                                    },
                                  ),
                                  
                                  _buildTextField(
                                    controller: _companyNameController,
                                    label: 'Nombre de Empresa',
                                    icon: Icons.business,
                                    isRequired: false,
                                  ),
                                  
                                  _buildTextField(
                                    controller: _descriptionController,
                                    label: 'Descripción',
                                    icon: Icons.description,
                                    maxLines: 3,
                                    isRequired: false,
                                  ),
                                  
                                  _buildTypeFormDropdown(),
                                  
                                  const SizedBox(height: 20),
                                  
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    child: Text(
                                      '* Campos obligatorios',
                                      style: GoogleFonts.workSans(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                        fontStyle: FontStyle.italic,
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
                ),
                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 770,
                  ),
                  decoration: const BoxDecoration(),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _createForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF08003F),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 48),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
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
                              'Crear Formulario',
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}