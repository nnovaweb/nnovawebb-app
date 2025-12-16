import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';

class EditUserWidget extends StatefulWidget {
  final Map<String, dynamic> user;
  
  const EditUserWidget({super.key, required this.user});

  @override
  State<EditUserWidget> createState() => _EditUserWidgetState();
}

class _EditUserWidgetState extends State<EditUserWidget> {
  final AppController appController = Get.find<AppController>();
  late TextEditingController _userNameController;
  late TextEditingController _passwordController;
  late TextEditingController _emailController;
  late TextEditingController _nameController;
  late TextEditingController _lastNameController;
  late TextEditingController _phoneController;
  late TextEditingController _photoController;
  int? _selectedRoleId;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _userNameController = TextEditingController(text: widget.user['userName'] ?? '');
    _passwordController = TextEditingController(); // Vacío por seguridad
    _emailController = TextEditingController(text: widget.user['email'] ?? '');
    _nameController = TextEditingController(text: widget.user['name'] ?? '');
    _lastNameController = TextEditingController(text: widget.user['lastName'] ?? '');
    _phoneController = TextEditingController(text: widget.user['phone']?.toString() ?? '');
    _photoController = TextEditingController(text: widget.user['photo'] ?? '');
    _selectedRoleId = widget.user['fkIdRoles'];
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    _nameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  Future<void> _updateUser() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final userData = {
          "userName": _userNameController.text.trim(),
          "email": _emailController.text.trim(),
          "name": _nameController.text.trim(),
          "lastName": _lastNameController.text.trim(),
          "phone": _phoneController.text.trim(),
          "photo": _photoController.text.trim(),
          "fkIdRoles": _selectedRoleId,
        };

        // Solo incluir password si se proporcionó uno nuevo
        if (_passwordController.text.isNotEmpty) {
          userData["password"] = _passwordController.text.trim();
        }

        final success = await editUserAPI(widget.user['id'], userData);
        
        if (success) {
          // Forzar la actualización de los datos
          await fetchUsersAPI();
          Get.back();
          Get.snackbar(
            'Éxito',
            'Usuario actualizado correctamente',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'Error',
            'Fallo al actualizar el usuario',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Error al actualizar usuario: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildRoleDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Rol *',
        labelStyle: GoogleFonts.workSans(
          color: const Color(0xFF08003F),
        ),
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
        final roles = appController.getListRols;
        return DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedRoleId,
            isExpanded: true,
            hint: Text(
              'Selecciona un rol',
              style: GoogleFonts.workSans(),
            ),
            items: roles.map<DropdownMenuItem<int>>((role) {
              return DropdownMenuItem<int>(
                value: role['id'],
                child: Text(
                  role['name'] ?? 'Sin nombre',
                  style: GoogleFonts.workSans(),
                ),
              );
            }).toList(),
            onChanged: (int? newValue) {
              setState(() {
                _selectedRoleId = newValue;
              });
            },
          ),
        );
      }),
    );
  }

  // Validación mejorada para teléfono (igual que en CreateUserWidget)
  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Teléfono es opcional
    }
    
    // Limpiar el número (remover espacios, guiones, etc.)
    final cleanPhone = value.replaceAll(RegExp(r'[^\d]'), '');
    
    // Validar que tenga exactamente 10 dígitos
    if (cleanPhone.length != 10) {
      return 'El teléfono debe tener 10 dígitos';
    }
    
    // Validar que sean solo números
    if (!RegExp(r'^\d+$').hasMatch(cleanPhone)) {
      return 'Solo se permiten números';
    }
    
    return null;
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
            'Editar Usuario',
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
                                  // Campo Nombre de Usuario
                                  TextFormField(
                                    controller: _userNameController,
                                    autofocus: true,
                                    textCapitalization: TextCapitalization.none,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      labelText: 'Nombre de Usuario *',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'El nombre de usuario es obligatorio';
                                      }
                                      return null;
                                    },
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Contraseña (opcional)
                                  TextFormField(
                                    controller: _passwordController,
                                    autofocus: false,
                                    obscureText: _obscurePassword,
                                    decoration: InputDecoration(
                                      labelText: 'Nueva Contraseña (dejar vacío para no cambiar)',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _obscurePassword
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: const Color(0xFF249707),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _obscurePassword = !_obscurePassword;
                                          });
                                        },
                                      ),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Email
                                  TextFormField(
                                    controller: _emailController,
                                    autofocus: false,
                                    keyboardType: TextInputType.emailAddress,
                                    decoration: InputDecoration(
                                      labelText: 'Email *',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'El email es obligatorio';
                                      }
                                      if (!value.contains('@')) {
                                        return 'Por favor ingresa un email válido';
                                      }
                                      return null;
                                    },
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Nombre
                                  TextFormField(
                                    controller: _nameController,
                                    autofocus: false,
                                    textCapitalization: TextCapitalization.words,
                                    decoration: InputDecoration(
                                      labelText: 'Nombre',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Apellido
                                  TextFormField(
                                    controller: _lastNameController,
                                    autofocus: false,
                                    textCapitalization: TextCapitalization.words,
                                    decoration: InputDecoration(
                                      labelText: 'Apellido',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Teléfono (MODIFICADO)
                                  TextFormField(
                                    controller: _phoneController,
                                    autofocus: false,
                                    keyboardType: TextInputType.phone,
                                    decoration: InputDecoration(
                                      labelText: 'Teléfono',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
                                      hintText: '10 dígitos (ej: 3123456789)',
                                      hintStyle: GoogleFonts.workSans(
                                        color: Colors.grey[600],
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                    validator: _validatePhone, // Usar el validador mejorado
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Foto
                                  TextFormField(
                                    controller: _photoController,
                                    autofocus: false,
                                    decoration: InputDecoration(
                                      labelText: 'URL de Foto',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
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
                                      contentPadding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 20),
                                    ),
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    cursorColor: const Color(0xFF249707),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Dropdown de Roles
                                  _buildRoleDropdown(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Botón Guardar Cambios
                Container(
                  constraints: const BoxConstraints(
                    maxWidth: 770,
                  ),
                  decoration: const BoxDecoration(),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _updateUser,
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