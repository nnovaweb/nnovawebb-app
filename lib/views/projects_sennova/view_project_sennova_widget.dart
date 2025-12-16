import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class ViewProjectSennovaWidget extends StatelessWidget {
  final Map<String, dynamic> project;
  
  const ViewProjectSennovaWidget({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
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
            project['name'] ?? 'Detalles del Proyecto',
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
                    padding: const EdgeInsets.only(top: 40),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    children: [
                      // Información del ID
                      _buildDetailItem(
                        icon: Icons.numbers,
                        label: 'ID',
                        value: project['id']?.toString() ?? 'N/A',
                      ),
                      
                      // Información del Nombre
                      _buildDetailItem(
                        icon: Icons.work,
                        label: 'Nombre del Proyecto',
                        value: project['name'] ?? 'N/A',
                      ),
                      
                      // Información de la Descripción
                      _buildDetailItem(
                        icon: Icons.description,
                        label: 'Descripción',
                        value: project['description'] ?? 'Sin descripción',
                      ),
                      
                      // Información de Fecha de Inicio
                      _buildDetailItem(
                        icon: Icons.calendar_today,
                        label: 'Fecha de Inicio',
                        value: project['startDate'] ?? 'N/A',
                      ),
                      
                      // Información de Fecha de Fin
                      _buildDetailItem(
                        icon: Icons.calendar_today,
                        label: 'Fecha de Fin',
                        value: project['endDate'] ?? 'No especificada',
                      ),
                      
                      // Información de la Asesoría
                      _buildDetailItem(
                        icon: Icons.school,
                        label: 'ID Asesoría',
                        value: project['fkIdConsultancies']?.toString() ?? 'N/A',
                      ),
                      
                      // Información de la Línea Sennova
                      _buildDetailItem(
                        icon: Icons.timeline,
                        label: 'ID Línea Sennova',
                        value: project['fkIdLinesSennova']?.toString() ?? 'N/A',
                      ),
                      
                      // Información adicional de la Asesoría (si está incluida)
                      if (project['consultancy'] != null) 
                        _buildDetailItem(
                          icon: Icons.school,
                          label: 'Descripción de la Asesoría',
                          value: project['consultancy']['description'] ?? 'N/A',
                        ),
                      
                      // Información adicional de la Línea Sennova (si está incluida)
                      if (project['lineSennova'] != null) 
                        _buildDetailItem(
                          icon: Icons.timeline,
                          label: 'Nombre de la Línea Sennova',
                          value: project['lineSennova']['name'] ?? 'N/A',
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
                        'Volver a Proyectos Sennova',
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

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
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
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(15, 0, 0, 0),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 20, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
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
                          value,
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
}