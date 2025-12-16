import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';

class EditApplicationFormWidget extends StatefulWidget {
  final Map<String, dynamic> form;
  
  const EditApplicationFormWidget({super.key, required this.form});

  @override
  State<EditApplicationFormWidget> createState() => _EditApplicationFormWidgetState();
}

class _EditApplicationFormWidgetState extends State<EditApplicationFormWidget> {
  final AppController appController = Get.find<AppController>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _companyNameController;
  late TextEditingController _descriptionController;
  
  late String _selectedUserType;
  late String _selectedIdentificationType;
  late int? _selectedTypeFormId;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.form['name'] ?? '');
    _emailController = TextEditingController(text: widget.form['email'] ?? '');
    _phoneController = TextEditingController(text: widget.form['phone']?.toString() ?? '');
    _companyNameController = TextEditingController(text: widget.form['companyName'] ?? '');
    _descriptionController = TextEditingController(text: widget.form['description'] ?? '');
    
    // **CORRECCIÓN IMPORTANTE**: Asegurar que los valores coincidan exactamente con los del dropdown
    final userTypeFromAPI = widget.form['userType'] ?? 'Empresario';
    final identificationTypeFromAPI = widget.form['identificationType'] ?? 'Cédula';
    
    _selectedUserType = _getValidUserType(userTypeFromAPI);
    _selectedIdentificationType = _getValidIdentificationType(identificationTypeFromAPI);
    _selectedTypeFormId = widget.form['fkIdTypeForms'];
  }

  // **FUNCIÓN PARA CORREGIR EL ERROR**: Asegura que el tipo de usuario sea uno de los valores válidos
  String _getValidUserType(String userTypeFromAPI) {
    final validUserTypes = ['Empresario', 'Estudiante', 'Docente', 'Externo'];
    
    // Buscar coincidencia exacta primero
    if (validUserTypes.contains(userTypeFromAPI)) {
      return userTypeFromAPI;
    }
    
    // Si no hay coincidencia exacta, buscar por similitud (case insensitive)
    final lowerUserType = userTypeFromAPI.toLowerCase();
    for (final validType in validUserTypes) {
      if (validType.toLowerCase() == lowerUserType) {
        return validType;
      }
    }
    
    // Si no se encuentra, usar valor por defecto
    return 'Empresario';
  }

  // **FUNCIÓN PARA CORREGIR EL ERROR**: Asegura que el tipo de identificación sea uno de los valores válidos
  String _getValidIdentificationType(String identificationTypeFromAPI) {
    final validIdentificationTypes = ['Cédula', 'Pasaporte', 'Cédula Extranjería', 'Tarjeta Identidad'];
    
    // Buscar coincidencia exacta primero
    if (validIdentificationTypes.contains(identificationTypeFromAPI)) {
      return identificationTypeFromAPI;
    }
    
    // Si no hay coincidencia exacta, buscar por similitud (case insensitive)
    final lowerIdentificationType = identificationTypeFromAPI.toLowerCase();
    for (final validType in validIdentificationTypes) {
      if (validType.toLowerCase() == lowerIdentificationType) {
        return validType;
      }
    }
    
    // Si no se encuentra, usar valor por defecto
    return 'Cédula';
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

  Future<void> _updateForm() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedUserType.isEmpty || _selectedIdentificationType.isEmpty || _selectedTypeFormId == null) {
        _showErrorSnackbar('Por favor completa todos los campos obligatorios');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        final formData = {
          "userType": _selectedUserType,
          "name": _nameController.text.trim(),
          "identificationType": _selectedIdentificationType,
          "email": _emailController.text.trim(),
          "phone": _phoneController.text.trim(),
          "companyName": _companyNameController.text.trim(),
          "description": _descriptionController.text.trim(),
          "fkIdTypeForms": _selectedTypeFormId,
        };

        print('📤 Enviando datos actualizados: $formData');

        final success = await editApplicationFormAPI(widget.form['id'], formData);
        
        if (success) {
          await fetchApplicationFormsAPI();
          Get.back();
          _showSuccessSnackbar('Formulario de aplicación actualizado correctamente');
        } else {
          _showErrorSnackbar('Fallo al actualizar el formulario de aplicación');
        }
      } catch (e) {
        _showErrorSnackbar('Error al actualizar formulario de aplicación: $e');
      } finally {
        setState(() {
          _isLoading = false;
        });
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
              color: Color(0xFF2ED305),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF249707),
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
              style: GoogleFonts.workSans(),
            ),
            items: items.map<DropdownMenuItem<String>>((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: GoogleFonts.workSans(),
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
              color: Color(0xFF2ED305),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF249707),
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
          return DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: _selectedTypeFormId,
              isExpanded: true,
              hint: Text(
                'Selecciona un tipo de formulario',
                style: GoogleFonts.workSans(),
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
                    style: GoogleFonts.workSans(),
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
          prefixIcon: Icon(icon),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF2ED305),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(0xFF249707),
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
          color: const Color(0xFF249707),
        ),
        cursorColor: const Color(0xFF249707),
        validator: isRequired ? (value) {
          if (value == null || value.isEmpty) {
            return 'Este campo es obligatorio';
          }
          if (label.toLowerCase().contains('email') && !value.contains('@')) {
            return 'Ingresa un email válido';
          }
          return null;
        } : null,
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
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
              color: Color(0xFF249707),
              size: 24,
            ),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Editar Formulario de Aplicación',
            style: GoogleFonts.workSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF249707),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 12, 8),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF249707),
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
                                  // Campos del formulario
                                  _buildDropdownField(
                                    label: 'Tipo de Usuario',
                                    value: _selectedUserType,
                                    items: ['Empresario', 'Estudiante', 'Docente', 'Externo'],
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        _selectedUserType = newValue!;
                                      });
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
                                      setState(() {
                                        _selectedIdentificationType = newValue!;
                                      });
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
                      onPressed: _isLoading ? null : _updateForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2ED305),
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
                              'Guardar Cambios',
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