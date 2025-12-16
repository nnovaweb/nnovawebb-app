import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/views/interface/registro/formulario_servicio_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class RegistroWidget extends StatefulWidget {
  const RegistroWidget({super.key});

  @override
  State<RegistroWidget> createState() => _RegistroWidgetState();
}

class _RegistroWidgetState extends State<RegistroWidget> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

void _nextPage() {
  if (_currentPageIndex < 2) {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  } else {
    // Navegar al formulario de servicio cuando esté en la última página
    Get.to(() => const FormularioServicioWidget());
  }
}

  Widget _buildPage({
    required String imagePath,
    required String title,
    required String description,
    required bool showNextButton,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Image.asset(
            imagePath,
            width: double.infinity,
            height: 500,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.workSans(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF08003F),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 0, 0),
                child: Text(
                  description,
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
              ),
              if (showNextButton)
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 4,
                              color: Colors.black.withOpacity(0.1),
                              offset: const Offset(0, 2),
                            )
                          ],
                        ),
                        child: IconButton(
                          onPressed: _nextPage,
                          icon: Icon(
                            Icons.navigate_next_rounded,
                            color: const Color(0xFF08003F),
                            size: 30,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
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
        backgroundColor: const Color(0xFFE4EBFF),
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Text(
            'Solicitud de Servicio',
            textAlign: TextAlign.center,
            style: GoogleFonts.workSans(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF08003F),
              shadows: const [
                Shadow(
                  color: Color(0xFF9DA6AF),
                  offset: Offset(0.5, 2.0),
                  blurRadius: 2.0,
                )
              ],
            ),
          ),
          centerTitle: false,
          elevation: 0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Barra de progreso
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: () {
                switch (_currentPageIndex) {
                  case 0:
                    return MediaQuery.sizeOf(context).width * 0.33;
                  case 1:
                    return MediaQuery.sizeOf(context).width * 0.66;
                  case 2:
                    return MediaQuery.sizeOf(context).width * 1.0;
                  default:
                    return MediaQuery.sizeOf(context).width * 0.33;
                }
              }(),
              height: 12,
              decoration: const BoxDecoration(
                color: Color(0xFF08003F),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(6),
                  bottomRight: Radius.circular(6),
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 700,
                child: Stack(
                  children: [
                    PageView(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPageIndex = index;
                        });
                      },
                      scrollDirection: Axis.horizontal,
                      children: [
                        // Página 1 - Registro en NNOVAWEB
                        _buildPage(
                          imagePath: 'assets/images/registro.png',
                          title: 'Registro en NNOVAWEB',
                          description: 'Para registrarte en nnovaweb necesitas llenar un formulario en nuestra página web para solicitar un servicio de sennovalab.',
                          showNextButton: true,
                        ),
                        // Página 2 - Beneficios
                        _buildPage(
                          imagePath: 'assets/images/beneficios.png',
                          title: 'Beneficios',
                          description: 'De esta forma podrás acceder a NNOVAWEB con un usuario y contraseña para dar un seguimiento a tu proyecto.',
                          showNextButton: true,
                        ),
                        // Página 3 - Requisitos
                        _buildPage(
                          imagePath: 'assets/images/requisitos.png',
                          title: 'Requisitos',
                          description: 'Necesitarás brindarnos la información esencial sobre tu empresa, el proyecto que deseas realizar y todo lo que tienes en mente.',
                          showNextButton: true,
                        ),
                      ],
                    ),
                    // Indicador de páginas
                    Align(
                      alignment: const AlignmentDirectional(0, 0.85),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 10),
                        child: SmoothPageIndicator(
                          controller: _pageController,
                          count: 3,
                          effect: const ExpandingDotsEffect(
                            expansionFactor: 2,
                            spacing: 8,
                            radius: 16,
                            dotWidth: 16,
                            dotHeight: 4,
                            dotColor: Color(0xFFB8B8B8),
                            activeDotColor: Color(0xFF08003F),
                            paintStyle: PaintingStyle.fill,
                          ),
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
    );
  }
}