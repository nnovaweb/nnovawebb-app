import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';

class EditProjectsMonitoringWidget extends StatefulWidget {
  final Map<String, dynamic> monitoring;
  
  const EditProjectsMonitoringWidget({super.key, required this.monitoring});

  @override
  State<EditProjectsMonitoringWidget> createState() => _EditProjectsMonitoringWidgetState();
}

class _EditProjectsMonitoringWidgetState extends State<EditProjectsMonitoringWidget> {
  final AppController appController = Get.find<AppController>();
  late TextEditingController _descriptionController;
  late TextEditingController _registrationDateController;
  late String _selectedPhase;
  late String _selectedState;
  int? _selectedUserId;
  int? _selectedProjectSennovaId;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // Lista de opciones para Fase
  final List<String> _phaseOptions = [
    'En progreso',
    'Completado', 
    'Pendiente',
    'Cancelado'
  ];

  // Lista de opciones para Estado
  final List<String> _stateOptions = [
    'Activo',
    'Inactivo'
  ];

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(text: widget.monitoring['description'] ?? '');
    _registrationDateController = TextEditingController(text: widget.monitoring['registrationDate'] ?? '');
    
    // Convertir el valor existente de fase a uno de los valores permitidos
    final existingPhase = widget.monitoring['phase'] ?? 'En progreso';
    _selectedPhase = _phaseOptions.contains(existingPhase) ? existingPhase : 'En progreso';
    
    // Convertir el valor existente de estado a "Activo" o "Inactivo"
    final existingState = widget.monitoring['state'] ?? 'Activo';
    if (existingState == 'Activo' || existingState == 'Inactivo') {
      _selectedState = existingState;
    } else {
      // Mapear estados antiguos a los nuevos
      if (existingState == 'En progreso' || existingState == 'Pendiente') {
        _selectedState = 'Activo';
      } else {
        _selectedState = 'Inactivo';
      }
    }
    
    _selectedUserId = widget.monitoring['fkIdUsers'];
    _selectedProjectSennovaId = widget.monitoring['fkIdProjectSennova'];
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _registrationDateController.dispose();
    super.dispose();
  }

  Future<void> _updateMonitoring() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedUserId == null || _selectedProjectSennovaId == null) {
        Get.snackbar(
          'Error',
          'Por favor selecciona un usuario y un proyecto Sennova',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        final monitoringData = {
          "phase": _selectedPhase,
          "state": _selectedState,
          "description": _descriptionController.text.trim(),
          "registrationDate": _registrationDateController.text.trim(),
          "fkIdUsers": _selectedUserId,
          "fkIdProjectSennova": _selectedProjectSennovaId,
        };

        final success = await editProjectsMonitoringAPI(widget.monitoring['id'], monitoringData);
        
        if (success) {
          await fetchProjectsMonitoringAPI();
          Get.back();
          Get.snackbar(
            'Éxito',
            'Monitoreo de proyecto actualizado correctamente',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'Error',
            'Fallo al actualizar el monitoreo',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Error al actualizar monitoreo: $e',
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

  Widget _buildUserDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Usuario Responsable *',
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
        final users = appController.getListUsers;
        return DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedUserId,
            isExpanded: true,
            items: users.map<DropdownMenuItem<int>>((user) {
              String name = '${user['name'] ?? ''} ${user['lastName'] ?? ''}';
              String userName = user['userName'] ?? '';
              String displayText = '$name ($userName)';
              displayText = displayText.length > 40 
                  ? '${displayText.substring(0, 40)}...' 
                  : displayText;
              return DropdownMenuItem<int>(
                value: user['id'],
                child: Text(
                  displayText,
                  style: GoogleFonts.workSans(),
                ),
              );
            }).toList(),
            onChanged: (int? newValue) {
              setState(() {
                _selectedUserId = newValue;
              });
            },
          ),
        );
      }),
    );
  }

  Widget _buildProjectSennovaDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Proyecto Sennova *',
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
        final projects = appController.getListProjectsSennova;
        return DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedProjectSennovaId,
            isExpanded: true,
            items: projects.map<DropdownMenuItem<int>>((project) {
              String name = project['name'] ?? 'Sin nombre';
              String displayText = name.length > 40 
                  ? '${name.substring(0, 40)}...' 
                  : name;
              return DropdownMenuItem<int>(
                value: project['id'],
                child: Text(
                  displayText,
                  style: GoogleFonts.workSans(),
                ),
              );
            }).toList(),
            onChanged: (int? newValue) {
              setState(() {
                _selectedProjectSennovaId = newValue;
              });
            },
          ),
        );
      }),
    );
  }

  Widget _buildPhaseDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Fase del Proyecto *',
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
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedPhase,
          isExpanded: true,
          items: _phaseOptions.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: GoogleFonts.workSans(),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedPhase = newValue!;
            });
          },
        ),
      ),
    );
  }

  Widget _buildStateDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Estado *',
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
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedState,
          isExpanded: true,
          items: _stateOptions.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: GoogleFonts.workSans(),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedState = newValue!;
            });
          },
        ),
      ),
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
            'Editar Monitoreo de Proyecto',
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
                                  // Dropdown Fase
                                  _buildPhaseDropdown(),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Dropdown Estado
                                  _buildStateDropdown(),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Descripción
                                  TextFormField(
                                    controller: _descriptionController,
                                    autofocus: false,
                                    textCapitalization: TextCapitalization.sentences,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      labelText: 'Descripción',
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
                                    style: GoogleFonts.workSans(
                                      color: const Color(0xFF249707),
                                    ),
                                    maxLines: 5,
                                    minLines: 3,
                                    cursorColor: const Color(0xFF249707),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Fecha de Registro
                                  TextFormField(
                                    controller: _registrationDateController,
                                    autofocus: false,
                                    readOnly: true,
                                    decoration: InputDecoration(
                                      labelText: 'Fecha de Registro *',
                                      labelStyle: GoogleFonts.workSans(
                                        color: const Color(0xFF08003F),
                                      ),
                                      prefixIcon: const Icon(Icons.calendar_today),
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
                                    onTap: () async {
                                      final DateTime? pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2100),
                                      );
                                      if (pickedDate != null) {
                                        _registrationDateController.text = 
                                            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                      }
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'La fecha de registro es obligatoria';
                                      }
                                      return null;
                                    },
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Dropdown Usuario
                                  _buildUserDropdown(),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Dropdown Proyecto Sennova
                                  _buildProjectSennovaDropdown(),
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
                      onPressed: _isLoading ? null : _updateMonitoring,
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