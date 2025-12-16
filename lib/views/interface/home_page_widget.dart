import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/views/interface/registro/registro_widget.dart';
import 'iniciarsesion/iniciar_sesion_widget.dart'; 

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}

class _HomePageWidgetState extends State<HomePageWidget> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void dispose() {
    super.dispose();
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
        body: Align(
          alignment: const AlignmentDirectional(0, 0),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 670),
            decoration: const BoxDecoration(
              color: Colors.white, 
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white, 
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          'https://media.istockphoto.com/id/540526464/photo/brilliant-ideas-in-the-making.jpg?s=612x612&w=0&k=20&c=N0YpZIKuldV0LfmKeLUl_nIkQrjDWbqk8W1vaEyyOrY=',
                        ),
                      ),
                    ),
                    child: Container(
                      width: 100,
                      height: 409,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0x00FFFFFF),
                            Colors.white 
                          ],
                          stops: const [0, 1],
                          begin: const AlignmentDirectional(0, -1),
                          end: const AlignmentDirectional(0, 1),
                        ),
                      ),
                      alignment: const AlignmentDirectional(0, 1),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(24, 64, 24, 24),
                        child: Text(
                          'Obtiene un servicio con NNOVAWEB',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.workSans(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF08003F),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(0, 44, 0, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                    Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 16),
                    child: ElevatedButton.icon(
                      onPressed: () {
                       
                        Get.to(() => const RegistroWidget());
                      },
                      icon: const Icon(Icons.person_add, size: 24),
                      label: const Text('Registrarse'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF08003F),
                        minimumSize: const Size(double.infinity, 60),
                        side: const BorderSide(color: Color(0xFF08003F), width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        textStyle: GoogleFonts.workSans(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 16),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Get.to(() => const IniciarSesionWidget());
                          },
                          icon: const Icon(Icons.door_sliding_rounded, size: 24),
                          label: const Text('Iniciar Sesión'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF08003F),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 60),
                            side: const BorderSide(color: Color(0xFF08003F), width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            textStyle: GoogleFonts.workSans(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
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