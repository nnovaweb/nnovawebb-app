import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class ViewProjectsMonitoringWidget extends StatelessWidget {
  final Map<String, dynamic> monitoring;
  
  const ViewProjectsMonitoringWidget({super.key, required this.monitoring});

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
            monitoring['phase'] ?? 'Detalles del Monitoreo',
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
                        value: monitoring['id']?.toString() ?? 'N/A',
                      ),
                      
                      // Información de la Fase
                      _buildDetailItem(
                        icon: Icons.assignment,
                        label: 'Fase del Proyecto',
                        value: monitoring['phase'] ?? 'N/A',
                      ),
                      
                      // Información del Estado
                      _buildDetailItem(
                        icon: Icons.access_time,
                        label: 'Estado',
                        value: monitoring['state'] ?? 'N/A',
                      ),
                      
                      // Información de la Descripción
                      _buildDetailItem(
                        icon: Icons.description,
                        label: 'Descripción',
                        value: monitoring['description'] ?? 'Sin descripción',
                      ),
                      
                      // Información de Fecha de Registro
                      _buildDetailItem(
                        icon: Icons.calendar_today,
                        label: 'Fecha de Registro',
                        value: monitoring['registrationDate'] ?? 'N/A',
                      ),
                      
                      // Información del Usuario
                      _buildDetailItem(
                        icon: Icons.person,
                        label: 'ID Usuario',
                        value: monitoring['fkIdUsers']?.toString() ?? 'N/A',
                      ),
                      
                      // Información del Proyecto Sennova
                      _buildDetailItem(
                        icon: Icons.work,
                        label: 'ID Proyecto Sennova',
                        value: monitoring['fkIdProjectSennova']?.toString() ?? 'N/A',
                      ),
                      
                      // Información adicional del Usuario (si está incluida)
                      if (monitoring['user'] != null) ...[
                        _buildDetailItem(
                          icon: Icons.person,
                          label: 'Usuario',
                          value: '${monitoring['user']['name'] ?? ''} ${monitoring['user']['lastName'] ?? ''}',
                        ),
                        _buildDetailItem(
                          icon: Icons.email,
                          label: 'Email del Usuario',
                          value: monitoring['user']['email'] ?? 'N/A',
                        ),
                        _buildDetailItem(
                          icon: Icons.person_pin,
                          label: 'Nombre de Usuario',
                          value: monitoring['user']['userName'] ?? 'N/A',
                        ),
                      ],
                      
                      // Información adicional del Proyecto Sennova (si está incluida)
                      if (monitoring['projectSennova'] != null) ...[
                        _buildDetailItem(
                          icon: Icons.work,
                          label: 'Proyecto Sennova',
                          value: monitoring['projectSennova']['name'] ?? 'N/A',
                        ),
                        _buildDetailItem(
                          icon: Icons.description,
                          label: 'Descripción del Proyecto',
                          value: monitoring['projectSennova']['description'] ?? 'Sin descripción',
                        ),
                      ],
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
                        'Volver a Monitoreo de Proyectos',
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