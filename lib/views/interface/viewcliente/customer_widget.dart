import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/controllers/app_controller.dart';
import 'package:nnovaweb_app/views/interface/viewcliente/customer_convocatorias_widget.dart';
import 'customer_profile_widget.dart';
import 'customer_project_widget.dart';

class CustomerWidget extends StatefulWidget {
  const CustomerWidget({super.key});

  @override
  State<CustomerWidget> createState() => _CustomerWidgetState();
}

class _CustomerWidgetState extends State<CustomerWidget> {
  final AppController appController = Get.find<AppController>();
  final scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isLoadingProject = true;

  @override
  void initState() {
    super.initState();
    _loadUserProject();
  }

  Future<void> _loadUserProject() async {
    if (mounted) {
      setState(() {
        _isLoadingProject = true;
      });
    }

    try {
      // Obtener el ID del usuario actual
      final userId = appController.currentUser['id'];
      if (userId != null) {
        await appController.loadUserProject(userId);
      }
    } catch (e) {
      print('❌ Error cargando proyecto: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingProject = false;
        });
      }
    }
  }

  // Función para obtener el texto de la fase
  String _getPhaseText() {
    if (_isLoadingProject) return 'Cargando...';
    if (!appController.hasProject) return 'Sin proyecto asignado';
    
    final project = appController.userProjectMonitoring;
    final phase = project['phase']?.toString() ?? 'No definida';
    
    // Convertir a mayúsculas
    return phase.toUpperCase();
  }

  // Función para obtener el texto del estado
  String _getStateText() {
    if (_isLoadingProject) return 'Cargando...';
    if (!appController.hasProject) return 'Sin estado';
    
    final project = appController.userProjectMonitoring;
    final state = project['state']?.toString() ?? 'No definido';
    
    // Convertir a mayúsculas
    return state.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => const CustomerConvocatoriasWidget());
          },
          backgroundColor: const Color(0xFF2CAF0D),
          elevation: 8,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.rocket,
            color: Colors.white,
            size: 24,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(0),
          child: AppBar(
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            actions: [],
            centerTitle: true,
            elevation: 0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header Section
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4,
                        color: const Color(0x33000000),
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // User Info Row
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(16, 32, 16, 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            // Profile Photo
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 0, 0),
                              child: InkWell(
                                onTap: () {
                                  Get.to(() => const CustomerProfileWidget());
                                },
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4,
                                        color: const Color(0x33000000),
                                        offset: const Offset(5, 2),
                                      )
                                    ],
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF5498FF),
                                      width: 4,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsetsDirectional.fromSTEB(2, 2, 2, 2),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(44),
                                      child: Container(
                                        color: const Color(0xFFF5F5F5),
                                        child: const Icon(
                                          Icons.person,
                                          size: 40,
                                          color: Color(0xFF08003F),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            // User Welcome Text
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 8, 0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '¡Bienvenido!',
                                      style: GoogleFonts.workSans(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800,
                                        color: const Color(0xFF08003F),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Es bueno verte de nuevo, ${appController.currentUser['name'] ?? 'Usuario'}',
                                      style: GoogleFonts.workSans(
                                        fontSize: 14,
                                        color: const Color(0xFF08003F),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Project Phases Title
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(16, 40, 16, 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.radio_button_checked,
                              color: const Color(0xFF2ED305),
                              size: 16,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Fases del Proyecto',
                                style: GoogleFonts.workSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF08003F),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Chart Container
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE0E0E0)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.bar_chart_rounded,
                                color: const Color(0xFF2ED305),
                                size: 50,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _isLoadingProject ? 'Cargando...' : _getPhaseText(),
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF08003F),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Visualización de fases del proyecto',
                                style: GoogleFonts.inter(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Project Status Section
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 3,
                          color: const Color(0x33000000),
                          offset: const Offset(0, 1),
                        )
                      ],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(0, 25, 0, 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section Title
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
                            child: Text(
                              'Etapa del proyecto',
                              style: GoogleFonts.interTight(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF08003F),
                              ),
                            ),
                          ),
                          
                          // Status Cards
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Card 1 - Project Stage
                                Expanded(
                                  child: Container(
                                    height: 120,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF8F9FA),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(color: const Color(0xFFE9ECEF)),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Tu proyecto está en:',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.interTight(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                              color: const Color(0xFF6C757D),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            _isLoadingProject ? 'Cargando...' : _getPhaseText(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.interTight(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF249707),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                
                                const SizedBox(width: 12),
                                
                                // Card 2 - Project Status
                                Expanded(
                                  child: Container(
                                    height: 120,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF8F9FA),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(color: const Color(0xFFE9ECEF)),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Tu proyecto está:',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.interTight(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w300,
                                              color: const Color(0xFF6C757D),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            _isLoadingProject ? 'Cargando...' : _getStateText(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.interTight(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xFF249707),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          // Project Info Button
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 0),
                            child: SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: () {
                                  Get.to(() => const CustomerProjectWidget());
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF5498FF),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  'Información de tu proyecto',
                                  style: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 15,
                                    color: Colors.white,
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
             
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}