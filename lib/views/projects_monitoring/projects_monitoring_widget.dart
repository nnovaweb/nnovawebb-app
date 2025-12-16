import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import '../interface/iniciarsesion/base_layout.dart';
import '../../controllers/app_controller.dart';
import '../../api/api_bienestar.dart';
import 'create_projects_monitoring_widget.dart';
import 'edit_projects_monitoring_widget.dart';
import 'view_projects_monitoring_widget.dart';

class ProjectsMonitoringWidget extends StatefulWidget {
  const ProjectsMonitoringWidget({super.key});

  @override
  State<ProjectsMonitoringWidget> createState() => _ProjectsMonitoringWidgetState();
}

class _ProjectsMonitoringWidgetState extends State<ProjectsMonitoringWidget> {
  final AppController appController = Get.find<AppController>();
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  String _errorMessage = '';
  List<dynamic> _filteredMonitoring = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    
    _searchController.addListener(_filterMonitoring);
    
    ever(appController.getListProjectsMonitoringObs, (_) {
      if (mounted) {
        _filterMonitoring();
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterMonitoring);
    _searchController.dispose();
    super.dispose();
  }

  void _filterMonitoring() {
    final searchText = _searchController.text.toLowerCase().trim();
    final allMonitoring = appController.getListProjectsMonitoring;
    
    if (searchText.isEmpty) {
      _filteredMonitoring = List.from(allMonitoring);
    } else {
      _filteredMonitoring = allMonitoring.where((monitoring) {
        final phase = (monitoring['phase'] ?? '').toString().toLowerCase();
        final state = (monitoring['state'] ?? '').toString().toLowerCase();
        final description = (monitoring['description'] ?? '').toString().toLowerCase();
        final registrationDate = (monitoring['registrationDate'] ?? '').toString().toLowerCase();
        final id = (monitoring['id'] ?? '').toString().toLowerCase();
        final userName = (monitoring['user']?['userName'] ?? '').toString().toLowerCase();
        final projectName = (monitoring['projectSennova']?['name'] ?? '').toString().toLowerCase();
        
        return phase.contains(searchText) || 
               state.contains(searchText) ||
               description.contains(searchText) ||
               registrationDate.contains(searchText) ||
               id.contains(searchText) ||
               userName.contains(searchText) ||
               projectName.contains(searchText);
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
        fetchProjectsMonitoringAPI(),
        fetchUsersAPI(),
        fetchProjectsSennovaAPI(),
      ]);
    } catch (e) {
      print('❌ Error en _loadData: $e');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _errorMessage = e.toString();
          });
        }
        _showErrorSnackbar('Error al cargar monitoreo de proyectos: $e');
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
    _filterMonitoring();
  }

  void _showCreateModal() {
    Get.to(() => const CreateProjectsMonitoringWidget())?.then((_) {
      _loadData();
    });
  }

  void _showEditModal(dynamic item) {
    Get.to(() => EditProjectsMonitoringWidget(monitoring: item))?.then((_) {
      _loadData();
    });
  }

  void _showViewModal(dynamic item) {
    Get.to(() => ViewProjectsMonitoringWidget(monitoring: item));
  }

  void _deleteProjectsMonitoring(int id, String phase) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        title: Text(
          'Confirmar Eliminación',
          style: GoogleFonts.workSans(),
        ),
        content: Text(
          '¿Está seguro de que desea eliminar el monitoreo de la fase "$phase"?',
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
        final success = await deleteProjectsMonitoringAPI(id);
        if (success) {
          await _loadData();
          _showSuccessSnackbar('Monitoreo de proyecto eliminado correctamente.');
        } else {
          _showErrorSnackbar('Fallo al eliminar el monitoreo.');
        }
      } catch (e) {
        _showErrorSnackbar('Error al eliminar monitoreo: $e');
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

  Widget _buildMonitoringCard(dynamic item) {
    String phase = item['phase'] ?? 'Sin fase';
    String displayText = phase.length > 20 
        ? '${phase.substring(0, 20)}...' 
        : phase;

    return Card(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      color: Theme.of(context).colorScheme.background,
      elevation: 25,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        width: 160,
        height: 120,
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
                padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 0),
                child: Text(
                  displayText,
                  style: GoogleFonts.workSans(
                    color: Colors.white,
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              
              const SizedBox(height: 10),
              
              Align(
                alignment: const AlignmentDirectional(0, 0),
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 0.312,
                  height: MediaQuery.sizeOf(context).height * 0.048,
                  decoration: BoxDecoration(
                    color: const Color(0xFF08003F),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2ED305),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () => _showEditModal(item),
                          icon: const Icon(
                            Icons.edit_square,
                            color: Colors.white,
                            size: 15,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                      
                      const SizedBox(width: 5),
                      
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF5498FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () => _showViewModal(item),
                          icon: const Icon(
                            Icons.visibility_outlined,
                            color: Colors.white,
                            size: 16,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ),
                      
                      const SizedBox(width: 5),
                      
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: const Color(0xFF911818),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          onPressed: () => _deleteProjectsMonitoring(item['id'], displayText),
                          icon: const Icon(
                            Icons.delete_outlined,
                            color: Colors.white,
                            size: 15,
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

  Widget _buildMonitoringRow(List<dynamic> monitoring, int startIndex) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (startIndex < monitoring.length) _buildMonitoringCard(monitoring[startIndex]),
        if (startIndex < monitoring.length && startIndex + 1 < monitoring.length) 
          const SizedBox(width: 16),
        if (startIndex + 1 < monitoring.length) _buildMonitoringCard(monitoring[startIndex + 1]),
      ],
    );
  }

  Widget _buildSearchBar() {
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
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 12),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              const SizedBox(width: 20),
              Expanded(
                child: TextFormField(
                  controller: _searchController,
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: 'Busca monitoreo de proyectos...',
                    labelStyle: GoogleFonts.workSans(
                      fontWeight: FontWeight.w500,
                    ),
                    hintText: 'Buscar por fase, estado, descripción, fecha, usuario o proyecto...',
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
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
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
                            ),
                            onPressed: _clearSearch,
                          )
                        : null,
                  ),
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 0, 0),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: IconButton(
                    onPressed: _filterMonitoring,
                    icon: Icon(
                      Icons.search_rounded,
                      color: Theme.of(context).colorScheme.onBackground,
                      size: 24,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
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
              'Cargando monitoreo de proyectos...',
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
            const Text(
              'Error al cargar monitoreo de proyectos',
              style: TextStyle(
                color: Color(0xFF08003F),
                fontSize: 18,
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

    final monitoring = _filteredMonitoring;
    
    if (monitoring.isEmpty) {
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
                        ? Icons.monitor_heart_outlined 
                        : Icons.search_off,
                    color: const Color(0xFF08003F),
                    size: 50,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _searchController.text.isEmpty
                        ? 'No hay monitoreo para mostrar'
                        : 'No se encontraron monitoreos para "${_searchController.text}"',
                    style: const TextStyle(
                      color: Color(0xFF08003F),
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  if (_searchController.text.isNotEmpty)
                    ElevatedButton(
                      onPressed: _clearSearch,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF08003F),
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
              padding: const EdgeInsets.fromLTRB(0, 20, 0, 20),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  if (_searchController.text.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        '${monitoring.length} monitoreo(s) encontrado(s)',
                        style: GoogleFonts.workSans(
                          color: const Color(0xFF08003F),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  
                  for (int i = 0; i < monitoring.length; i += 2)
                    Column(
                      children: [
                        _buildMonitoringRow(monitoring, i),
                        if (i + 2 < monitoring.length) const SizedBox(height: 8),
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
      title: 'Monitoreo de Proyectos',
      showFAB: true,
      onFABPressed: _showCreateModal,
      appBarActions: [
        if (_searchController.text.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.clear_all, color: Colors.white),
            onPressed: _clearSearch,
            tooltip: 'Limpiar búsqueda',
          ),
        IconButton(
          icon: const Icon(Icons.refresh, color: Colors.white),
          onPressed: _loadData,
          tooltip: 'Recargar monitoreo de proyectos',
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