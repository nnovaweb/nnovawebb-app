import 'package:get/get.dart';
import 'package:nnovaweb_app/api/api_bienestar.dart';

class AppController extends GetxController {
  // Variables de estado de la aplicación
  final _currentPage = 0.obs;
  final _appBarTitle = 'Inicio'.obs;

  // Listas de datos
  final _listRols = [].obs;
  final _listUsers = [].obs;
  final _listConsultancies = [].obs;
  final _listUsersForConsultancies = [].obs; 
  final _listCategoriesNews = [].obs;
  final _listInformationSennova = [].obs;
  final _listNews = [].obs;
  final _listLinesSennova = [].obs;
  final _listProjectsSennova = [].obs;
  final _listProjectsMonitoring = [].obs;
  final _listTypeForms = [].obs;
  final _listSatisfactionSurveys = [].obs;
  final _listApplicationForms = [].obs;

  // Variables para autenticación
  final _isAuthenticated = false.obs;
  final _currentUser = <String, dynamic>{}.obs;
  final _userRole = ''.obs;

  // Variables para el proyecto del usuario - AGREGADAS
  final _userProjectMonitoring = <String, dynamic>{}.obs;
  final _hasProject = false.obs;

  // ========== GETTERS ==========
  
  // Autenticación
  bool get isAuthenticated => _isAuthenticated.value;
  Map<String, dynamic> get currentUser => _currentUser;
  String get userRole => _userRole.value;

  // Proyecto del usuario - AGREGADOS
  Map<String, dynamic> get userProjectMonitoring => _userProjectMonitoring.value;
  bool get hasProject => _hasProject.value;

  // Navegación
  int get currentPage => _currentPage.value;
  String get appBarTitle => _appBarTitle.value;

  // Listas
  List get getListRols => _listRols;
  List get getListUsers => _listUsers;
  List get getListConsultancies => _listConsultancies;
  List get getListUsersForConsultancies => _listUsersForConsultancies;
  List get getListCategoriesNews => _listCategoriesNews;
  List get getListInformationSennova => _listInformationSennova;
  List get getListNews => _listNews;
  List get getListLinesSennova => _listLinesSennova;
  List get getListProjectsSennova => _listProjectsSennova;
  List get getListProjectsMonitoring => _listProjectsMonitoring;
  List get getListTypeForms => _listTypeForms;
  List get getListSatisfactionSurveys => _listSatisfactionSurveys;
  List get getListApplicationForms => _listApplicationForms;

  // Observables para reactividad
  RxList get getListRolsObs => _listRols;
  RxList get getListUsersObs => _listUsers;
  RxList get getListConsultanciesObs => _listConsultancies;
  RxList get getListCategoriesNewsObs => _listCategoriesNews;
  RxList get getListNewsObs => _listNews;
  RxList get getListInformationSennovaObs => _listInformationSennova;
  RxList get getListLinesSennovaObs => _listLinesSennova;
  RxList get getListProjectsSennovaObs => _listProjectsSennova;
  RxList get getListTypeFormsObs => _listTypeForms;
  RxList get getListSatisfactionSurveysObs => _listSatisfactionSurveys;
  RxList get getListApplicationFormsObs => _listApplicationForms;
  RxList get getListProjectsMonitoringObs => _listProjectsMonitoring;

  // ========== MÉTODOS DE AUTENTICACIÓN ==========
  
  void loginUser(Map<String, dynamic> userData) {
    _currentUser.value = userData;
    _userRole.value = userData['rol']?['name'] ?? userData['role']?['name'] ?? '';
    _isAuthenticated.value = true;
    
    print('✅ Usuario autenticado: ${userData['email']}');
    print('✅ Rol del usuario: ${_userRole.value}');
    print('✅ Datos completos: $userData');
  }

  void logout() {
    _isAuthenticated.value = false;
    _currentUser.value = {};
    _userRole.value = '';
    _userProjectMonitoring.value = {};
    _hasProject.value = false;
    print('🚪 Usuario cerró sesión');
  }

  bool isAdmin() {
    print('🔍 Verificando si es admin: Rol actual = "${_userRole.value}"');
    return _userRole.value == 'Administradores';
  }

  // ========== MÉTODOS PARA PROYECTO DEL USUARIO - AGREGADOS ==========

Future<void> loadUserProject(int userId) async {
  try {
    print('🔄 Cargando proyecto para usuario ID: $userId');
    
    final Map<String, dynamic>? project = await getProjectsMonitoringByUserIdAPI(userId);
    
    if (project != null && project.isNotEmpty) {
      setUserProjectMonitoring(project);
      print('✅ Proyecto cargado para usuario: $userId');
    } else {
      clearUserProjectMonitoring();
      print('ℹ️ Usuario no tiene proyecto asignado');
    }
  } catch (e) {
    print('❌ Error cargando proyecto: $e');
    clearUserProjectMonitoring();
  }
}

void setUserProjectMonitoring(Map<String, dynamic> project) {
  _userProjectMonitoring.value = project;
  _hasProject.value = true;
  print('🎯 Proyecto asignado al usuario');
}



void clearUserProjectMonitoring() {
  _userProjectMonitoring.value = {};
  _hasProject.value = false;
  print('🧹 Proyecto del usuario limpiado');
}

  void setPage(int pageIndex, String title) {
    _currentPage.value = pageIndex;
    _appBarTitle.value = title;
  }

  void setPageTitle(String title) {
    _appBarTitle.value = title;
  }

  void setListRols(List itemList) {
    _listRols.value = itemList;
  }
  
  void setListUsers(List itemList) {
    _listUsers.value = itemList;
  }

  void setListConsultancies(List itemList) {
    _listConsultancies.value = itemList;
  }

  void setListCategoriesNews(List itemList) {
    _listCategoriesNews.value = itemList;
  }

  void setListUsersForConsultancies(List itemList) {
    _listUsersForConsultancies.value = itemList;
  }

  void setListInformationSennova(List itemList) { 
    _listInformationSennova.value = itemList;
  }

  void setListNews(List itemList) {
    _listNews.value = itemList;
  }

  void setListLinesSennova(List itemList) {
    _listLinesSennova.value = itemList;
  }

  void setListProjectsSennova(List itemList) {
    _listProjectsSennova.value = itemList;
  }

  void setListProjectsMonitoring(List itemList) {
    _listProjectsMonitoring.value = itemList;
  }

  void setListTypeForms(List itemList) {
    _listTypeForms.value = itemList;
  }

  void setListSatisfactionSurveys(List itemList) {
    _listSatisfactionSurveys.value = itemList;
  }

  void setListApplicationForms(List itemList) {
    _listApplicationForms.value = itemList;
  }
}