import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../interface/iniciarsesion/base_layout.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';
import 'create_satisfaction_survey_widget.dart';
import 'edit_satisfaction_survey_widget.dart';
import 'view_satisfaction_survey_widget.dart';

class SatisfactionSurveyWidget extends StatefulWidget {
  const SatisfactionSurveyWidget({super.key});

  @override
  State<SatisfactionSurveyWidget> createState() => _SatisfactionSurveyWidgetState();
}

class _SatisfactionSurveyWidgetState extends State<SatisfactionSurveyWidget> {
  final AppController appController = Get.find<AppController>();
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  String _errorMessage = '';
  List<dynamic> _filteredSurveys = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    
    _searchController.addListener(_filterSurveys);
    
    ever(appController.getListSatisfactionSurveysObs, (_) {
      if (mounted) {
        _filterSurveys();
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterSurveys);
    _searchController.dispose();
    super.dispose();
  }

  void _filterSurveys() {
    final searchText = _searchController.text.toLowerCase().trim();
    final allSurveys = appController.getListSatisfactionSurveys;
    
    if (searchText.isEmpty) {
      _filteredSurveys = List.from(allSurveys);
    } else {
      _filteredSurveys = allSurveys.where((survey) {
        final typeFormDescription = (survey['typeForm']?['description'] ?? '').toString().toLowerCase();
        final observations = (survey['observations'] ?? '').toString().toLowerCase();
        final id = (survey['id'] ?? '').toString().toLowerCase();
        
        return typeFormDescription.contains(searchText) || 
               observations.contains(searchText) ||
               id.contains(searchText);
      }).toList();
    }
    
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _loadData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _isLoading = true;
          _errorMessage = '';
        });
      }
    });

    try {
      await Future.wait([
        fetchSatisfactionSurveysAPI(),
        fetchTypeFormsAPI(),
      ]);
    } catch (e) {
      print('❌ Error en _loadData: $e');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _errorMessage = e.toString();
          });
        }
        _showErrorSnackbar('Error al cargar encuestas de satisfacción: $e');
      });
    } finally {
      if (mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
          }
        });
      }
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _filterSurveys();
  }

  void _showCreateModal() {
    Get.to(() => const CreateSatisfactionSurveyWidget())?.then((_) {
      _loadData();
    });
  }

  void _showEditModal(dynamic item) {
    Get.to(() => EditSatisfactionSurveyWidget(survey: item))?.then((_) {
      _loadData();
    });
  }

  void _showViewModal(dynamic item) {
    Get.to(() => ViewSatisfactionSurveyWidget(survey: item));
  }

  void _deleteSatisfactionSurvey(int id, String description) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: Text(
          'Confirmar Eliminación',
          style: GoogleFonts.workSans(),
        ),
        content: Text(
          '¿Está seguro de que desea eliminar la encuesta de satisfacción "$description"?',
          style: GoogleFonts.workSans(),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(
              'Cancelar',
              style: GoogleFonts.workSans(),
            ),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(
              'Eliminar',
              style: GoogleFonts.workSans(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        final success = await deleteSatisfactionSurveyAPI(id);
        if (success) {
          await _loadData();
          _showSuccessSnackbar('Encuesta de satisfacción eliminada correctamente.');
        } else {
          _showErrorSnackbar('Fallo al eliminar la encuesta.');
        }
      } catch (e) {
        _showErrorSnackbar('Error al eliminar encuesta: $e');
      }
    }
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'Éxito',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  // TARJETA DE SATISFACTION SURVEY - Mismo diseño que UsersWidget
  Widget _buildSurveyCard(dynamic item) {
    String typeFormDescription = item['typeForm']?['description'] ?? 'Sin tipo de formulario';
    String displayText = typeFormDescription.length > 20 
        ? '${typeFormDescription.substring(0, 20)}...' 
        : typeFormDescription;

    // Calcular promedio
    double averageRating = 0;
    int totalRatings = 0;
    int count = 0;
    
    List<String> surveys = [
      item['surveyOne'],
      item['surveyTwo'],
      item['surveyThree'],
      item['surveyFour'],
      item['surveyFive'],
      item['surveySix'],
      item['surveySeven'],
      item['surveyEight'],
    ];
    
    for (var survey in surveys) {
      if (survey != null) {
        int rating = int.tryParse(survey) ?? 0;
        totalRatings += rating;
        count++;
      }
    }
    
    if (count > 0) {
      averageRating = totalRatings / count;
    }

    // Determinar el tamaño de la tarjeta según el dispositivo
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    final double cardWidth = isMobile ? 
        MediaQuery.of(context).size.width * 0.42 : 
        160;
    final double cardHeight = isMobile ? 
        120 : 
        120;

    return Card(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      color: Theme.of(context).colorScheme.background,
      elevation: 25,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        width: cardWidth,
        height: cardHeight,
        decoration: const BoxDecoration(
          color: Color(0xCF08003F),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                child: Text(
                  displayText,
                  style: GoogleFonts.workSans(
                    color: Colors.white,
                    fontSize: isMobile ? 14 : 16,
                    decoration: TextDecoration.underline,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              // Rating promedio
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.star,
                      color: const Color(0xFFFFD700),
                      size: isMobile ? 14 : 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      averageRating.toStringAsFixed(1),
                      style: GoogleFonts.workSans(
                        color: Colors.white,
                        fontSize: isMobile ? 12 : 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '/5',
                      style: GoogleFonts.workSans(
                        color: Colors.white70,
                        fontSize: isMobile ? 10 : 12,
                      ),
                    ),
                  ],
                ),
              ),
              
              Align(
                alignment: const AlignmentDirectional(0, 0),
                child: Container(
                  width: MediaQuery.sizeOf(context).width * (isMobile ? 0.35 : 0.312),
                  height: MediaQuery.sizeOf(context).height * (isMobile ? 0.04 : 0.048),
                  decoration: BoxDecoration(
                    color: const Color(0xFF08003F),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // BOTÓN EDITAR
                      Container(
                        width: isMobile ? 26 : 30,
                        height: isMobile ? 26 : 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2ED305),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () => _showEditModal(item),
                          icon: Icon(
                            Icons.edit_square,
                            color: Colors.white,
                            size: isMobile ? 13 : 15,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                      
                      SizedBox(width: isMobile ? 4 : 5),
                      
                      // BOTÓN VER
                      Container(
                        width: isMobile ? 26 : 30,
                        height: isMobile ? 26 : 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF5498FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () => _showViewModal(item),
                          icon: Icon(
                            Icons.visibility_outlined,
                            color: Colors.white,
                            size: isMobile ? 14 : 16,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                      
                      SizedBox(width: isMobile ? 4 : 5),
                      
                      // BOTÓN ELIMINAR
                      Container(
                        width: isMobile ? 26 : 30,
                        height: isMobile ? 26 : 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF911818),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () => _deleteSatisfactionSurvey(item['id'], displayText),
                          icon: Icon(
                            Icons.delete_outlined,
                            color: Colors.white,
                            size: isMobile ? 13 : 15,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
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

  Widget _buildSurveyRow(List<dynamic> surveys, int startIndex) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (startIndex < surveys.length) _buildSurveyCard(surveys[startIndex]),
        if (startIndex < surveys.length && startIndex + 1 < surveys.length) 
          SizedBox(width: isMobile ? 12 : 16),
        if (startIndex + 1 < surveys.length) _buildSurveyCard(surveys[startIndex + 1]),
      ],
    );
  }

  Widget _buildSearchBar() {
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    
    return Align(
      alignment: const AlignmentDirectional(0, 0),
      child: Container(
        constraints: BoxConstraints(
          minHeight: MediaQuery.sizeOf(context).height * 0.105,
        ),
        decoration: const BoxDecoration(
          color: Color(0xC008003F),
        ),
        alignment: const AlignmentDirectional(0, 0),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            isMobile ? 12 : 16, 
            8, 
            isMobile ? 12 : 16, 
            12
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (!isMobile) const SizedBox(width: 20),
              Expanded(
                child: TextFormField(
                  controller: _searchController,
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: 'Buscar encuestas...',
                    labelStyle: GoogleFonts.workSans(
                      fontWeight: FontWeight.w500,
                    ),
                    hintText: 'Buscar por tipo de formulario, observaciones o ID...',
                    hintStyle: GoogleFonts.workSans(
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[600],
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).colorScheme.background,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    focusedBorder:  OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFF08003F),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.background,
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.clear,
                              color: Colors.grey[600],
                              size: isMobile ? 18 : 24,
                            ),
                            onPressed: _clearSearch,
                          )
                        : null,
                  ),
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.w500,
                    fontSize: isMobile ? 14 : 16,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  isMobile ? 8 : 12, 
                  0, 
                  0, 
                  0
                ),
                child: Container(
                  width: isMobile ? 40 : 44,
                  height: isMobile ? 40 : 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(isMobile ? 20 : 30),
                  ),
                  child: IconButton(
                    onPressed: _filterSurveys,
                    icon: Icon(
                      Icons.search_rounded,
                      color: Theme.of(context).colorScheme.onBackground,
                      size: isMobile ? 20 : 24,
                    ),
                  ),
                ),
              ),
              if (!isMobile) const SizedBox(width: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Color(0xFF08003F),
            ),
            SizedBox(height: 20),
            Text(
              'Cargando encuestas de satisfacción...',
              style: TextStyle(
                color: Color(0xFF08003F),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }
    
    if (_errorMessage.isNotEmpty) {
      final bool isMobile = MediaQuery.of(context).size.width < 600;
      
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 50,
            ),
            const SizedBox(height: 20),
            Text(
              'Error al cargar encuestas',
              style: TextStyle(
                color: const Color(0xFF08003F),
                fontSize: isMobile ? 16 : 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _errorMessage,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadData,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF08003F),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                'Reintentar',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }

    final surveys = _filteredSurveys;
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    
    if (surveys.isEmpty) {
      return Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _searchController.text.isEmpty 
                        ? Icons.assignment_outlined 
                        : Icons.search_off,
                    color: const Color(0xFF08003F),
                    size: isMobile ? 40 : 50,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _searchController.text.isEmpty
                        ? 'No hay encuestas de satisfacción para mostrar'
                        : 'No se encontraron encuestas para "${_searchController.text}"',
                    style: TextStyle(
                      color: const Color(0xFF08003F),
                      fontSize: isMobile ? 16 : 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  if (_searchController.text.isNotEmpty)
                    ElevatedButton(
                      onPressed: _clearSearch,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF08003F),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text(
                        'Limpiar búsqueda',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  else
                    ElevatedButton(
                      onPressed: _loadData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF08003F),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text(
                        'Recargar',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        _buildSearchBar(),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isMobile ? 8 : 0, 
                isMobile ? 12 : 20, 
                isMobile ? 8 : 0, 
                isMobile ? 12 : 20
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  // Mostrar contador de resultados
                  if (_searchController.text.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        '${surveys.length} encuesta(s) encontrada(s)',
                        style: GoogleFonts.workSans(
                          color: const Color(0xFF08003F),
                          fontSize: isMobile ? 13 : 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  
                  // Lista de encuestas
                  for (int i = 0; i < surveys.length; i += 2)
                    Column(
                      children: [
                        _buildSurveyRow(surveys, i),
                        if (i + 2 < surveys.length) SizedBox(height: isMobile ? 8 : 12),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      title: 'Encuestas de Satisfacción',
      showFAB: true,
      onFABPressed: _showCreateModal,
      appBarActions: [
        // Botón para limpiar búsqueda si hay texto
        if (_searchController.text.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.clear_all, color: Colors.white),
            onPressed: _clearSearch,
            tooltip: 'Limpiar búsqueda',
          ),
        IconButton(
          icon: const Icon(Icons.refresh, color: Colors.white),
          onPressed: _loadData,
          tooltip: 'Recargar encuestas',
        ),
      ],
      child: Container(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height,
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage('assets/images/bg.png'),
          ),
        ),
        child: _buildContent(),
      ),
    );
  }
}