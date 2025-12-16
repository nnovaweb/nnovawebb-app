import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/controllers/app_controller.dart';
import 'package:nnovaweb_app/views/interface/viewcliente/survey_widget.dart';

class CustomerProjectWidget extends StatefulWidget {
  const CustomerProjectWidget({super.key});

  @override
  State<CustomerProjectWidget> createState() => _CustomerProjectWidgetState();
}

class _CustomerProjectWidgetState extends State<CustomerProjectWidget> {
  final AppController appController = Get.find<AppController>();

  
  String _formatDate(dynamic date) {
    if (date == null) return 'Fecha no disponible';
    
    try {
      final dateStr = date.toString();
      if (dateStr.contains('T')) {
        final dateTime = DateTime.parse(dateStr);
        final day = dateTime.day;
        final month = _getMonthName(dateTime.month);
        final year = dateTime.year;
        
        return '$day de $month del $year';
      }
      return dateStr;
    } catch (e) {
      return date.toString();
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    return months[month - 1];
  }


  String _getProjectDescription() {
    if (!appController.hasProject) {
      return 'No tienes proyectos asignados.';
    }
    
    final project = appController.userProjectMonitoring;
    final description = project['description']?.toString();
    
    
    if (description == null || description.isEmpty) {
      return 'Este proyecto no tiene descripción disponible.';
    }
    
    return description;
  }

  String _getStartDate() {
    if (!appController.hasProject) {
      return 'Fecha no disponible';
    }
    
    final project = appController.userProjectMonitoring;
    
    if (project['projectSennova'] != null && project['projectSennova']['startDate'] != null) {
      return _formatDate(project['projectSennova']['startDate']);
    }
    
   
    if (project['registrationDate'] != null) {
      return _formatDate(project['registrationDate']);
    }
    
    return 'Fecha no disponible';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () => Get.back(),
          child: Icon(
            Icons.chevron_left_rounded,
            color: Color(0xFF08003F),
            size: 32,
          ),
        ),
        title: Text(
          'Descripción del proyecto',
          style: GoogleFonts.inter(
            color: Color(0xFF08003F),
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        actions: [],
        centerTitle: false,
        elevation: 0,
      ),
      body: SafeArea(
        top: true,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
             
                    ClipRRect(
                      child: Image.asset(
                        'images/info_proyecto.png', 
                        width: MediaQuery.sizeOf(context).width,
                        height: 270.81,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: MediaQuery.sizeOf(context).width,
                            height: 270.81,
                            color: Color(0xFFF5F5F5),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image_not_supported,
                                    size: 60,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Imagen no encontrada',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
               
    
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(20, 15, 20, 5),
                      child: Text(
                        _getProjectDescription(), 
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Color(0xFF666666),
                          height: 1.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    
                    Divider(
                      height: 24,
                      thickness: 2,
                      indent: 20,
                      endIndent: 20,
                      color: Color(0xFFE0E0E0),
                    ),
                    
                    ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(16, 15, 16, 8),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 3,
                                  color: Color(0x2F1D2429),
                                  offset: Offset(0.0, 1),
                                )
                              ],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            'Fecha de creación',
                                            style: GoogleFonts.outfit(
                                              color: Color(0xFF08003F),
                                              fontSize: 14,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  
                                  Divider(
                                    height: 24,
                                    thickness: 2,
                                    color: Color(0xFFF5F5F5),
                                  ),
                                  
                                  Text(
                                    _getStartDate(), // Aquí va la fecha REAL
                                    style: GoogleFonts.interTight(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF08003F),
                                    ),
                                  ),
                                  
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(0, 4, 0, 5),
                                    child: Text(
                                      'Desde este día tu proyecto está en las mejores manos.',
                                      style: GoogleFonts.inter(
                                        color: Color(0xFF666666),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 24),
              child: ElevatedButton(
                onPressed: () {
                  Get.to(() => const SurveyWidget()); 
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF2CAF0D),
                  foregroundColor: Colors.white,
                  minimumSize: Size(300, 50),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                ),
                child: Text(
                  'Encuesta de Satisfacción',
                  style: GoogleFonts.interTight(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}