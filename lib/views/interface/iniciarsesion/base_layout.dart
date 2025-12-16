import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/views/application_forms/application_forms_widget.dart';
import 'package:nnovaweb_app/views/categories_news/categories_news_widget.dart';
import 'package:nnovaweb_app/views/consultancies/consultancies_widget.dart';
import 'package:nnovaweb_app/views/information_sennova/information_sennova_widget.dart';
import 'package:nnovaweb_app/views/interface/iniciarsesion/welcome_widget.dart';
import 'package:nnovaweb_app/views/lines_sennova/lines_sennova_widget.dart';
import 'package:nnovaweb_app/views/news/news_widget.dart';
import 'package:nnovaweb_app/views/projects_monitoring/projects_monitoring_widget.dart';
import 'package:nnovaweb_app/views/projects_sennova/projects_sennova_widget.dart';
import 'package:nnovaweb_app/views/satisfaction_survey/satisfaction_survey_widget.dart';
import 'package:nnovaweb_app/views/type_forms/type_forms_widget.dart';
import 'iniciar_sesion_widget.dart';
import '../../users/users_widget.dart';
import '../../roles/roles_widget.dart';
import '../../../controllers/app_controller.dart';

class BaseLayout extends StatefulWidget {
  final Widget child;
  final String title;
  final bool showFAB;
  final VoidCallback? onFABPressed;
  final List<Widget>? appBarActions;

  const BaseLayout({
    super.key,
    required this.child,
    required this.title,
    this.showFAB = false,
    this.onFABPressed,
    this.appBarActions,
  });

  @override
  State<BaseLayout> createState() => _BaseLayoutState();
}

class _BaseLayoutState extends State<BaseLayout> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final AppController appController = Get.find<AppController>();

  @override
  void initState() {
    super.initState();
  
    appController.setPageTitle(widget.title);
  }

 void _navigateToPage(int pageIndex, String title) {
  appController.setPageTitle(title);
  scaffoldKey.currentState?.closeDrawer();
  
  switch (pageIndex) {
    case 0:
      Get.offAll(() => const WelcomeWidget()); 
      break;
    case 1:
      Get.offAll(() => const UsersWidget());
      break;
     
    case 2:
      Get.offAll(() => const RolesWidget());
      break;
    case 3:
      Get.offAll(() => const ConsultanciesWidget());
      break;
      case 4:
      Get.offAll(() => const CategoriesNewsWidget()); 
      break;
      case 5:
      Get.offAll(() => const NewsWidget()); 
      break;
      case 6:
      Get.offAll(() => const InformationSennovaWidget()); 
      break;
      case 7:
      Get.offAll(() => const LinesSennovaWidget()); 
      break;
        case 8:
      Get.offAll(() => const ProjectsSennovaWidget()); 
      break;
       case 9:
      Get.offAll(() => const ProjectsMonitoringWidget()); 
      break;
      case 10:
      Get.offAll(() => const TypeFormsWidget()); 
      break;
      case 11:
      Get.offAll(() => const SatisfactionSurveyWidget()); 
      break;
        case 12:
        Get.offAll(() => const ApplicationFormsWidget()); 
        break;
  }
}

  Widget _buildDrawerItem(IconData icon, String text, int pageIndex) {
    return GestureDetector(
      onTap: () => _navigateToPage(pageIndex, text),
      child: Container(
        width: 100,
        height: 100,
        constraints: BoxConstraints(
          minWidth: MediaQuery.sizeOf(context).width * 0.59,
          minHeight: MediaQuery.sizeOf(context).height * 0.055,
          maxWidth: MediaQuery.sizeOf(context).width * 0.59,
          maxHeight: MediaQuery.sizeOf(context).height * 0.055,
        ),
        decoration: BoxDecoration(
          color: const Color(0x40FFFFFF),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(width: 30),
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(width: 25),
            
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.workSans(
                  color: Colors.white,
                  fontSize: 16,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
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
        key: scaffoldKey,
        backgroundColor: Colors.white,
        floatingActionButton: widget.showFAB
            ? FloatingActionButton(
                onPressed: widget.onFABPressed,
                backgroundColor: const Color(0xFF08003F),
                elevation: 50,
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              )
            : null,
        drawer: Drawer(
          elevation: 25,
          child: Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              color: Color(0xFF08003F),
            ),
            
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 80),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
                    child: Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        minWidth: MediaQuery.sizeOf(context).width * 0.65,
                        minHeight: 180,
                        maxWidth: MediaQuery.sizeOf(context).width * 0.65,
                        maxHeight: 180,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x40FFFFFF),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 4,
                            color: Color(0x520E151B),
                            offset: Offset(0.0, 2),
                          )
                        ],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.background,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/Foto-Perfil.png',
                                  width: double.infinity,
                                  height: MediaQuery.sizeOf(context).height * 0.2,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () async {
                                    Get.dialog(
                                      AlertDialog(
                                        title: const Text('Cerrar sesión'),
                                        content: const Text('Estás a punto de cerrar sesión en nnovaweb'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Get.back(result: false),
                                            child: const Text('Cancelar'),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Get.back(result: true);
                                              Get.offAll(() => const IniciarSesionWidget());
                                            },
                                            child: const Text('Confirmar'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.exit_to_app_rounded,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    padding: EdgeInsets.zero,
                                    minimumSize: const Size(40, 40),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                IconButton(
                                  onPressed: () {
                                    print('IconButton pressed ...');
                                  },
                                  icon: const Icon(
                                    Icons.face,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    padding: EdgeInsets.zero,
                                    minimumSize: const Size(50, 50),
                                  ),
                                ),
                                const SizedBox(height: 15),
                              ],
                            ),
                            const SizedBox(width: 5),
                          ],
                        ),
                      ),
                    ),
                  ),
                  
                  
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      _buildDrawerItem(Icons.home_filled, 'Inicio', 0),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.people_alt, 'Usuarios', 1),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.people_alt, 'Roles', 2),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.school, 'Asesoría', 3),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.article, 'Categorias noticias', 4),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.info, 'Noticias', 5),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.timeline, 'Información', 6),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.category, 'Lineas', 7),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.work, 'Proyectos', 8),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.monitor_heart, 'Monitoreo', 9),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.assignment, 'Tipos Formularios', 10),
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.star, 'Encuestas', 11), 
                      const SizedBox(height: 10),
                      _buildDrawerItem(Icons.assignment_turned_in, 'Formularios ', 12),
                    ],
                  ),
                  
                  const SizedBox(height: 45),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      'SENNOVALAB | C.R.U.D',
                      style: GoogleFonts.workSans(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        appBar: AppBar(
          backgroundColor: const Color(0xFF08003F),
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () {
              scaffoldKey.currentState!.openDrawer();
            },
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
              size: 24,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              padding: EdgeInsets.zero,
              minimumSize: const Size(54, 54),
            ),
          ),
          title: Obx(() => Text(
            appController.appBarTitle,
            style: GoogleFonts.workSans(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              shadows: const [
                Shadow(
                  color: Color(0xFFB8B8B8),
                  offset: Offset(2.0, 2.0),
                  blurRadius: 2.0,
                )
              ],
            ),
          )),
          actions: widget.appBarActions ?? [],
          centerTitle: false,
          elevation: 0,
        ),
        body: widget.child,
      ),
    );
  }
}