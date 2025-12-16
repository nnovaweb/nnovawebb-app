import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/controllers/app_controller.dart';

class CustomerProfileWidget extends StatefulWidget {
  const CustomerProfileWidget({super.key});

  @override
  State<CustomerProfileWidget> createState() => _CustomerProfileWidgetState();
}

class _CustomerProfileWidgetState extends State<CustomerProfileWidget> {
  final AppController appController = Get.find<AppController>();

  @override
  void initState() {
    super.initState();
  }

  // Función para obtener el nombre completo
  String _getFullName() {
    final user = appController.currentUser;
    final name = user['name'] ?? '';
    final lastName = user['lastName'] ?? '';
    
    if (name.isNotEmpty && lastName.isNotEmpty) {
      return '$name $lastName';
    } else if (name.isNotEmpty) {
      return name;
    } else {
      return 'Usuario';
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = appController.currentUser;
    final fullName = _getFullName();
    final userEmail = user['email'] ?? 'No disponible';
    final userPhone = user['phone']?.toString() ?? 'No disponible';

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF1A4588),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1A4588),
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 30,
            ),
            style: IconButton.styleFrom(
              minimumSize: const Size(60, 60),
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 4,
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('images/fondo_perfil.png'),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // Foto de perfil
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 35, 16, 0),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF08003F), Color(0xFF5498FF)],
                      stops: [0.5, 1],
                      begin: AlignmentDirectional(1, -1),
                      end: AlignmentDirectional(-1, 1),
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            shape: BoxShape.circle,
                          ),
                          child: user['photo'] != null && user['photo'].toString().isNotEmpty
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.network(
                                    user['photo'],
                                    width: 92,
                                    height: 92,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.person,
                                        size: 40,
                                        color: Color(0xFF08003F),
                                      );
                                    },
                                  ),
                                )
                              : const Icon(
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
              
              // Nombre completo
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 16, 0, 0),
                child: Text(
                  fullName,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.workSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              
              // Email
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 0),
                child: Text(
                  userEmail,
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xC1F1F4F8),
                    fontSize: 14,
                  ),
                ),
              ),
              
              // Formulario
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(0, 44, 0, 0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          blurRadius: 3,
                          color: Color(0x33000000),
                          offset: Offset(0, -1),
                        )
                      ],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header del formulario
                          Container(
                            width: MediaQuery.sizeOf(context).width,
                            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // Botón de salir
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(0, 5, 5, 0),
                                  child: IconButton(
                                    onPressed: () {
                                      appController.logout();
                                      Get.offAllNamed('/login');
                                    },
                                    style: IconButton.styleFrom(
                                      backgroundColor: const Color(0xFF5498FF),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.all(8),
                                    ),
                                    icon: const Icon(
                                      Icons.exit_to_app,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                                
                                // Título
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(0, 10, 160, 0),
                                  child: Text(
                                    'Tu información',
                                    style: GoogleFonts.workSans(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF08003F),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          // Información del usuario en tarjetas
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(16, 20, 16, 16),
                            child: Column(
                              children: [
                                // Tarjeta de información básica
                                _buildInfoCard(
                                  icon: Icons.person_outline,
                                  title: 'Información Personal',
                                  items: [
                                    _buildInfoItem(
                                      label: 'Nombre Completo',
                                      value: fullName,
                                    ),
                                  ],
                                ),
                                
                                const SizedBox(height: 16),
                                
                                // Tarjeta de información de contacto
                                _buildInfoCard(
                                  icon: Icons.contact_mail_outlined,
                                  title: 'Información de Contacto',
                                  items: [
                                    _buildInfoItem(
                                      label: 'Correo Electrónico',
                                      value: userEmail,
                                    ),
                                    if (userPhone.isNotEmpty && userPhone != 'No disponible')
                                      _buildInfoItem(
                                        label: 'Teléfono',
                                        value: userPhone,
                                      ),
                                  ],
                                ),
                                
                                const SizedBox(height: 16),
                                
                                // Tarjeta de proyecto (si tiene)
                                if (appController.hasProject)
                                  _buildInfoCard(
                                    icon: Icons.assignment_outlined,
                                    title: 'Proyecto Asignado',
                                    items: [
                                      _buildInfoItem(
                                        label: 'Proyecto',
                                        value: appController.userProjectMonitoring['projectSennova']?['name'] ?? 
                                               appController.userProjectMonitoring['projectName'] ?? 'N/A',
                                      ),
                                      _buildInfoItem(
                                        label: 'Fase',
                                        value: appController.userProjectMonitoring['phase']?.toString() ?? 'N/A',
                                      ),
                                      _buildInfoItem(
                                        label: 'Estado',
                                        value: appController.userProjectMonitoring['state']?.toString() ?? 'N/A',
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required List<Widget> items,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: const Color(0xFF08003F),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: GoogleFonts.workSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF08003F),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              '$label:',
              style: GoogleFonts.workSans(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF666666),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: GoogleFonts.workSans(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF08003F),
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}