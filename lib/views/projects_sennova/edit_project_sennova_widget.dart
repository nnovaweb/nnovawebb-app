import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';

class EditProjectSennovaWidget extends StatefulWidget {
  final Map<String, dynamic> project;
  
  const EditProjectSennovaWidget({super.key, required this.project});

  @override
  State<EditProjectSennovaWidget> createState() => _EditProjectSennovaWidgetState();
}

class _EditProjectSennovaWidgetState extends State<EditProjectSennovaWidget> {
  final AppController appController = Get.find<AppController>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _startDateController;
  late TextEditingController _endDateController;
  int? _selectedConsultancyId;
  int? _selectedLineSennovaId;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.project['name'] ?? '');
    _descriptionController = TextEditingController(text: widget.project['description'] ?? '');
    _startDateController = TextEditingController(text: widget.project['startDate'] ?? '');
    _endDateController = TextEditingController(text: widget.project['endDate'] ?? '');
    _selectedConsultancyId = widget.project['fkIdConsultancies'];
    _selectedLineSennovaId = widget.project['fkIdLinesSennova'];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  Future<void> _updateProject() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        final projectData = {
          "name": _nameController.text.trim(),
          "description": _descriptionController.text.trim(),
          "startDate": _startDateController.text.trim(),
          "endDate": _endDateController.text.trim(),
          "fkIdConsultancies": _selectedConsultancyId,
          "fkIdLinesSennova": _selectedLineSennovaId,
        };

        final success = await editProjectSennovaAPI(widget.project['id'], projectData);
        
        if (success) {
          // Forzar la actualización de los datos
          await fetchProjectsSennovaAPI();
          Get.back();
          Get.snackbar(
            'Éxito',
            'Proyecto Sennova actualizado correctamente',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'Error',
            'Fallo al actualizar el proyecto Sennova',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } catch (e) {
        Get.snackbar(
          'Error',
          'Error al actualizar proyecto Sennova: $e',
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

  Widget _buildConsultancyDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Asesoría *',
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
        final consultancies = appController.getListConsultancies;
        return DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedConsultancyId,
            isExpanded: true,
            hint: Text(
              'Selecciona una asesoría',
              style: GoogleFonts.workSans(),
            ),
            items: consultancies.map<DropdownMenuItem<int>>((consultancy) {
              String description = consultancy['description'] ?? 'Sin descripción';
              String displayText = description.length > 40 
                  ? '${description.substring(0, 40)}...' 
                  : description;
              return DropdownMenuItem<int>(
                value: consultancy['id'],
                child: Text(
                  displayText,
                  style: GoogleFonts.workSans(),
                ),
              );
            }).toList(),
            onChanged: (int? newValue) {
              setState(() {
                _selectedConsultancyId = newValue;
              });
            },
          ),
        );
      }),
    );
  }

  Widget _buildLineSennovaDropdown() {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: 'Línea Sennova *',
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
        final lines = appController.getListLinesSennova;
        return DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: _selectedLineSennovaId,
            isExpanded: true,
            hint: Text(
              'Selecciona una línea Sennova',
              style: GoogleFonts.workSans(),
            ),
            items: lines.map<DropdownMenuItem<int>>((line) {
              String name = line['name'] ?? 'Sin nombre';
              return DropdownMenuItem<int>(
                value: line['id'],
                child: Text(
                  name,
                  style: GoogleFonts.workSans(),
                ),
              );
            }).toList(),
            onChanged: (int? newValue) {
              setState(() {
                _selectedLineSennovaId = newValue;
              });
            },
          ),
        );
      }),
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
            'Editar Proyecto Sennova',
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
                                  // Campo Nombre del Proyecto
                                  TextFormField(
                                    controller: _nameController,
                                    autofocus: true,
                                    textCapitalization: TextCapitalization.words,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      labelText: 'Nombre del Proyecto *',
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
                                        return 'El nombre del proyecto es obligatorio';
                                      }
                                      return null;
                                    },
                                  ),
                                  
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
                                      alignLabelWithHint: true,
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
                                  
                                  // Campo Fecha de Inicio
                                  TextFormField(
                                    controller: _startDateController,
                                    autofocus: false,
                                    readOnly: true,
                                    decoration: InputDecoration(
                                      labelText: 'Fecha de Inicio *',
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
                                        _startDateController.text = 
                                            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                      }
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'La fecha de inicio es obligatoria';
                                      }
                                      return null;
                                    },
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Campo Fecha de Fin
                                  TextFormField(
                                    controller: _endDateController,
                                    autofocus: false,
                                    readOnly: true,
                                    decoration: InputDecoration(
                                      labelText: 'Fecha de Fin',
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
                                        _endDateController.text = 
                                            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                      }
                                    },
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Dropdown de Asesorías
                                  _buildConsultancyDropdown(),
                                  
                                  const SizedBox(height: 16),
                                  
                                  // Dropdown de Líneas Sennova
                                  _buildLineSennovaDropdown(),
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
                      onPressed: _isLoading ? null : _updateProject,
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