import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';

class EditSatisfactionSurveyWidget extends StatefulWidget {
  final Map<String, dynamic> survey;
  
  const EditSatisfactionSurveyWidget({super.key, required this.survey});

  @override
  State<EditSatisfactionSurveyWidget> createState() => _EditSatisfactionSurveyWidgetState();
}

class _EditSatisfactionSurveyWidgetState extends State<EditSatisfactionSurveyWidget> {
  final AppController appController = Get.find<AppController>();
  late TextEditingController _observationsController;
  int? _selectedTypeFormId;
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;


  late String _surveyOne;
  late String _surveyTwo;
  late String _surveyThree;
  late String _surveyFour;
  late String _surveyFive;
  late String _surveySix;
  late String _surveySeven;
  late String _surveyEight;

  String _getQuestionText(int questionNumber) {
    switch (questionNumber) {
      case 1:
        return 'Información oportuna y clara';
      case 2:
        return 'Atención del personal';
      case 3:
        return 'Resultados en tiempos establecidos';
      case 4:
        return 'Cumplimiento de lo acordado';
      case 5:
        return 'Calidad y confiabilidad del servicio';
      case 6:
        return 'Recomendaría los servicios';
      case 7:
        return 'Medio de conocimiento';
      case 8:
        return 'Sugerencias de mejora';
      default:
        return 'Pregunta $questionNumber';
    }
  }

  // Método para obtener la descripción completa (tooltip)
  String _getFullQuestionText(int questionNumber) {
    switch (questionNumber) {
      case 1:
        return '¿La información suministrada por SENNOVALAB durante todo el proceso del servicio fue oportuna y clara? (cotización, solicitud forma de pago, entrega de informes)';
      case 2:
        return '¿Cómo califica la atención del personal?';
      case 3:
        return '¿Se entregaron los resultados esperados en los tiempos establecidos?';
      case 4:
        return '¿Se efectuó a cabalidad lo acordado para la prestación del servicio?';
      case 5:
        return '¿En general como califica la calidad y confiabilidad del servicio prestado por SENNOVALAB?';
      case 6:
        return '¿Recomendaría los servicios de SENNOVALAB?';
      case 7:
        return '¿Cómo se enteró de nuestros servicios?';
      case 8:
        return '¿En qué podemos mejorar?';
      default:
        return 'Pregunta $questionNumber';
    }
  }

  @override
  void initState() {
    super.initState();
    _surveyOne = widget.survey['surveyOne'] ?? '1';
    _surveyTwo = widget.survey['surveyTwo'] ?? '1';
    _surveyThree = widget.survey['surveyThree'] ?? '1';
    _surveyFour = widget.survey['surveyFour'] ?? '1';
    _surveyFive = widget.survey['surveyFive'] ?? '1';
    _surveySix = widget.survey['surveySix'] ?? '1';
    _surveySeven = widget.survey['surveySeven'] ?? '1';
    _surveyEight = widget.survey['surveyEight'] ?? '1';
    _observationsController = TextEditingController(text: widget.survey['observations'] ?? '');
    _selectedTypeFormId = widget.survey['fkIdTypeForms'];
  }

  @override
  void dispose() {
    _observationsController.dispose();
    super.dispose();
  }

  Future<void> _updateSurvey() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedTypeFormId == null) {
        _showErrorSnackbar('Por favor selecciona un tipo de formulario');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        final surveyData = {
          "surveyOne": _surveyOne,
          "surveyTwo": _surveyTwo,
          "surveyThree": _surveyThree,
          "surveyFour": _surveyFour,
          "surveyFive": _surveyFive,
          "surveySix": _surveySix,
          "surveySeven": _surveySeven,
          "surveyEight": _surveyEight,
          "observations": _observationsController.text.trim(),
          "fkIdTypeForms": _selectedTypeFormId,
        };

        final success = await editSatisfactionSurveyAPI(widget.survey['id'], surveyData);
        
        if (success) {
          await fetchSatisfactionSurveysAPI();
          Get.back();
          _showSuccessSnackbar('Encuesta de satisfacción actualizada correctamente');
        } else {
          _showErrorSnackbar('Fallo al actualizar la encuesta');
        }
      } catch (e) {
        _showErrorSnackbar('Error al actualizar encuesta: $e');
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildRatingField(String label, String currentValue, Function(String) onChanged, int questionNumber) {
    int currentRating = int.tryParse(currentValue) ?? 1;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2ED305), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF08003F),
                    fontSize: 16,
                  ),
                ),
              ),
              Tooltip(
                message: _getFullQuestionText(questionNumber),
                triggerMode: TooltipTriggerMode.tap,
                child: Icon(
                  Icons.help_outline,
                  color: const Color(0xFF08003F),
                  size: 20,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Selector de rating
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF08003F)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: currentRating > 1 ? () {
                    onChanged((currentRating - 1).toString());
                  } : null,
                  icon: const Icon(Icons.remove),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF08003F),
                    foregroundColor: Colors.white,
                  ),
                ),
                
                Text(
                  '$currentRating',
                  style: GoogleFonts.workSans(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF08003F),
                  ),
                ),
                
                IconButton(
                  onPressed: currentRating < 5 ? () {
                    onChanged((currentRating + 1).toString());
                  } : null,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF08003F),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Escala
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '1 - Mal',
                style: GoogleFonts.workSans(
                  fontSize: 12,
                  color: const Color(0xFF757575),
                ),
              ),
              Text(
                '5 - Excelente',
                style: GoogleFonts.workSans(
                  fontSize: 12,
                  color: const Color(0xFF757575),
                ),
              ),
            ],
          ),
        ],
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
            'Editar Encuesta de Satisfacción',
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
                                  _buildTypeFormDropdown(),
                                  
                                  Text(
                                    'Calificaciones (1 = Mal, 5 = Excelente)',
                                    style: GoogleFonts.workSans(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF08003F),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  
                                  _buildRatingField('Pregunta 1: Información oportuna y clara', _surveyOne, (value) {
                                    setState(() {
                                      _surveyOne = value;
                                    });
                                  }, 1),
                                  
                                  _buildRatingField('Pregunta 2: Atención del personal', _surveyTwo, (value) {
                                    setState(() {
                                      _surveyTwo = value;
                                    });
                                  }, 2),
                                  
                                  _buildRatingField('Pregunta 3: Resultados en tiempos establecidos', _surveyThree, (value) {
                                    setState(() {
                                      _surveyThree = value;
                                    });
                                  }, 3),
                                  
                                  _buildRatingField('Pregunta 4: Cumplimiento de lo acordado', _surveyFour, (value) {
                                    setState(() {
                                      _surveyFour = value;
                                    });
                                  }, 4),
                                  
                                  _buildRatingField('Pregunta 5: Calidad y confiabilidad del servicio', _surveyFive, (value) {
                                    setState(() {
                                      _surveyFive = value;
                                    });
                                  }, 5),
                                  
                                  _buildRatingField('Pregunta 6: Recomendaría los servicios', _surveySix, (value) {
                                    setState(() {
                                      _surveySix = value;
                                    });
                                  }, 6),
                                  
                                  _buildRatingField('Pregunta 7: Medio de conocimiento', _surveySeven, (value) {
                                    setState(() {
                                      _surveySeven = value;
                                    });
                                  }, 7),
                                  
                                  _buildRatingField('Pregunta 8: Sugerencias de mejora', _surveyEight, (value) {
                                    setState(() {
                                      _surveyEight = value;
                                    });
                                  }, 8),
                                  
                                  
                                  TextFormField(
                                    controller: _observationsController,
                                    autofocus: false,
                                    textCapitalization: TextCapitalization.sentences,
                                    decoration: InputDecoration(
                                      labelText: 'Observaciones',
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
                                    maxLines: 4,
                                    minLines: 3,
                                    cursorColor: const Color(0xFF249707),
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
                      onPressed: _isLoading ? null : _updateSurvey,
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