import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

class ViewConsultancyWidget extends StatelessWidget {
  final Map<String, dynamic> consultancy;
  
  const ViewConsultancyWidget({super.key, required this.consultancy});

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
            'Detalles de la Asesoría',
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
                    
                      _buildDetailItem(
                        icon: Icons.numbers,
                        label: 'ID',
                        value: consultancy['id']?.toString() ?? 'N/A',
                      ),
           
                      _buildDetailItem(
                        icon: Icons.calendar_today,
                        label: 'Fecha',
                        value: consultancy['date'] ?? 'N/A',
                      ),
                    
                      _buildDetailItem(
                        icon: Icons.access_time,
                        label: 'Estado',
                        value: consultancy['state'] ?? 'N/A',
                      ),
                  
                      _buildDetailItem(
                        icon: Icons.description,
                        label: 'Descripción',
                        value: consultancy['description'] ?? 'Sin descripción',
                      ),
                      _buildDetailItem(
                        icon: Icons.person,
                        label: 'ID Usuario',
                        value: consultancy['fkIdUsers']?.toString() ?? 'N/A',
                      ),
                      
                      if (consultancy['user'] != null) ...[
                        _buildDetailItem(
                          icon: Icons.person,
                          label: 'Usuario',
                          value: '${consultancy['user']['name'] ?? ''} ${consultancy['user']['lastName'] ?? ''}',
                        ),
                        _buildDetailItem(
                          icon: Icons.email,
                          label: 'Email del Usuario',
                          value: consultancy['user']['email'] ?? 'N/A',
                        ),
                        _buildDetailItem(
                          icon: Icons.person_pin,
                          label: 'Nombre de Usuario',
                          value: consultancy['user']['userName'] ?? 'N/A',
                        ),
                      ],
                    ],
                  ),
                ),
              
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
                        'Volver a Asesorías',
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