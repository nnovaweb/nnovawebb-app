import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class ViewApplicationFormWidget extends StatelessWidget {
  final Map<String, dynamic> form;
  
  const ViewApplicationFormWidget({super.key, required this.form});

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
                          value.isEmpty ? 'No especificado' : value,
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
            'Formulario de Aplicación',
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
                      // Información del formulario
                      _buildDetailItem(
                        icon: Icons.numbers,
                        label: 'ID',
                        value: form['id']?.toString() ?? 'N/A',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.person,
                        label: 'Tipo de Usuario',
                        value: form['userType'] ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.person_outline,
                        label: 'Nombre Completo',
                        value: form['name'] ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.badge,
                        label: 'Tipo de Identificación',
                        value: form['identificationType'] ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.email,
                        label: 'Email',
                        value: form['email'] ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.phone,
                        label: 'Teléfono',
                        value: form['phone']?.toString() ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.business,
                        label: 'Nombre de Empresa',
                        value: form['companyName'] ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.description,
                        label: 'Descripción',
                        value: form['description'] ?? 'No especificado',
                      ),
                      
                      _buildDetailItem(
                        icon: Icons.assignment,
                        label: 'Tipo de Formulario ID',
                        value: form['fkIdTypeForms']?.toString() ?? 'N/A',
                      ),
                      
                      if (form['typeForm'] != null) 
                        _buildDetailItem(
                          icon: Icons.assignment_turned_in,
                          label: 'Tipo de Formulario',
                          value: form['typeForm']['description'] ?? 'N/A',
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
                        'Volver a Formularios',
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