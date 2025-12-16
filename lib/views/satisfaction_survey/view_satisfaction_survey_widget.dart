import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class ViewSatisfactionSurveyWidget extends StatelessWidget {
  final Map<String, dynamic> survey;
  
  const ViewSatisfactionSurveyWidget({super.key, required this.survey});

  // Método para obtener el texto de cada pregunta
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

  // Método para obtener la descripción completa de cada pregunta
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

  Widget _buildRatingDisplay(String label, String value, String fullQuestion) {
    int rating = int.tryParse(value) ?? 1;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF8EBBFF),
          boxShadow: const [
            BoxShadow(
              blurRadius: 3,
              color: Color(0x33000000),
              offset: Offset(0, 1),
            )
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título corto
              Row(
                children: [
                  Icon(
                    Icons.quiz,
                    color: Colors.white,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      label,
                      style: GoogleFonts.workSans(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 8),
              
              // Pregunta completa (más pequeña)
              Text(
                fullQuestion,
                style: GoogleFonts.workSans(
                  color: const Color(0xD9FFFFFF),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
              
              SizedBox(height: 12),
              
              // Calificación con estrellas
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(5, (index) {
                      int starNumber = index + 1;
                      return Icon(
                        starNumber <= rating ? Icons.star : Icons.star_border,
                        color: const Color(0xFFFFD700),
                        size: 24,
                      );
                    }),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$rating/5',
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF08003F),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    bool isObservations = false,
  }) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF8EBBFF),
          boxShadow: const [
            BoxShadow(
              blurRadius: 3,
              color: Color(0x33000000),
              offset: Offset(0, 1),
            )
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 0, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: GoogleFonts.workSans(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                        child: Text(
                          value.isEmpty ? 'Sin observaciones' : value,
                          style: GoogleFonts.workSans(
                            color: const Color(0xD9FFFFFF),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Calcular promedio
    double averageRating = 0;
    int totalRatings = 0;
    int count = 0;
    
    List<String> surveys = [
      survey['surveyOne'],
      survey['surveyTwo'],
      survey['surveyThree'],
      survey['surveyFour'],
      survey['surveyFive'],
      survey['surveySix'],
      survey['surveySeven'],
      survey['surveyEight'],
    ];
    
    for (var surveyValue in surveys) {
      if (surveyValue != null) {
        int rating = int.tryParse(surveyValue) ?? 0;
        totalRatings += rating;
        count++;
      }
    }
    
    if (count > 0) {
      averageRating = totalRatings / count;
    }

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF4084EB),
        appBar: AppBar(
          backgroundColor: const Color(0xFF4084EB),
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 24,
            ),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Encuesta de Satisfacción',
            style: GoogleFonts.workSans(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: false,
          elevation: 0,
        ),
        body: SafeArea(
          top: true,
          child: Container(
            height: MediaQuery.sizeOf(context).height,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4084EB), Color(0xFF062C64)],
                stops: [0, 1],
                begin: AlignmentDirectional(0, -1),
                end: AlignmentDirectional(0, 1),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(top: 20),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    children: [
                      // Información del ID
                      _buildDetailItem(
                        icon: Icons.numbers,
                        label: 'ID',
                        value: survey['id']?.toString() ?? 'N/A',
                      ),
                      
                      // Tipo de formulario
                      _buildDetailItem(
                        icon: Icons.assignment,
                        label: 'Tipo de Formulario',
                        value: survey['typeForm']?['description'] ?? 'N/A',
                      ),
                      
                      // Calificación promedio
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.white,
                                  size: 30,
                                ),
                                SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Calificación Promedio',
                                      style: GoogleFonts.workSans(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${averageRating.toStringAsFixed(1)} / 5.0',
                                      style: GoogleFonts.workSans(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      
                      // Preguntas y calificaciones
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 8),
                        child: Text(
                          'Calificaciones por Pregunta:',
                          style: GoogleFonts.workSans(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      
                      _buildRatingDisplay('Pregunta 1', survey['surveyOne'] ?? '1', _getFullQuestionText(1)),
                      _buildRatingDisplay('Pregunta 2', survey['surveyTwo'] ?? '1', _getFullQuestionText(2)),
                      _buildRatingDisplay('Pregunta 3', survey['surveyThree'] ?? '1', _getFullQuestionText(3)),
                      _buildRatingDisplay('Pregunta 4', survey['surveyFour'] ?? '1', _getFullQuestionText(4)),
                      _buildRatingDisplay('Pregunta 5', survey['surveyFive'] ?? '1', _getFullQuestionText(5)),
                      _buildRatingDisplay('Pregunta 6', survey['surveySix'] ?? '1', _getFullQuestionText(6)),
                      _buildRatingDisplay('Pregunta 7', survey['surveySeven'] ?? '1', _getFullQuestionText(7)),
                      _buildRatingDisplay('Pregunta 8', survey['surveyEight'] ?? '1', _getFullQuestionText(8)),
                      
                      // Observaciones
                      _buildDetailItem(
                        icon: Icons.comment,
                        label: 'Observaciones',
                        value: survey['observations'] ?? '',
                        isObservations: true,
                      ),
                    ],
                  ),
                ),
                // Botón para regresar
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF4084EB),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Volver a Encuestas',
                        style: GoogleFonts.workSans(
                          fontWeight: FontWeight.bold,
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