import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:nnovaweb_app/controllers/app_controller.dart';


const baseUrl = "https://flutter-project-formative.onrender.com";


//roles
Future<void> fetchRolsAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/roles'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListRols(responseData["data"]);
    } else {
      throw Exception('Error al cargar roles: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar roles: $e');
  }
}

Future<bool> createRolAPI(String name, String description) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final data = {
      "name": name,
      "description": description,
    };

    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/roles'),
      headers: headers,
      body: jsonEncode(data)
    );

    if (response.statusCode == 201) {
      await fetchRolsAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editRolAPI(int id, String newName, String description) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final data = {
      "name": newName,
      "description": description,
    };

    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/roles/$id'),
      headers: headers,
      body: jsonEncode(data)
    );

    if (response.statusCode == 200) {
      await fetchRolsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteRolAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/roles/$id')
    );

    if (response.statusCode == 200) {
      await fetchRolsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

// usuarios
Future<void> fetchUsersAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/users'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListUsers(responseData["data"]);
    } else {
      throw Exception('Error al cargar usuarios: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar usuarios: $e');
  }
}

Future<bool> createUserAPI(Map<String, dynamic> userData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/users'),
      headers: headers,
      body: jsonEncode(userData)
    );

    print('📤 Status Code Create: ${response.statusCode}');
    print('📤 Response Body Create: ${response.body}');

    if (response.statusCode == 201) {
      await fetchUsersAPI();
      return true;
    } else {
      // Mostrar el error específico
      final errorData = jsonDecode(response.body);
      final errorMessage = errorData['data']['error'] ?? 'Error desconocido';
      print('❌ Error de API Create: $errorMessage');
      return false;
    }
  } catch (e) {
    print('❌ Error en createUserAPI: $e');
    return false;
  }
}

Future<bool> editUserAPI(int id, Map<String, dynamic> userData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/users/$id'),
      headers: headers,
      body: jsonEncode(userData)
    );

    print('📤 Status Code Edit: ${response.statusCode}');
    print('📤 Response Body Edit: ${response.body}');

    if (response.statusCode == 200) {
      await fetchUsersAPI();
      return true;
    } else {
      // Mostrar el error específico
      final errorData = jsonDecode(response.body);
      final errorMessage = errorData['data']['error'] ?? 'Error desconocido';
      print('❌ Error de API Edit: $errorMessage');
      return false;
    }
  } catch (e) {
    print('❌ Error en editUserAPI: $e');
    return false;
  }
}

Future<bool> deleteUserAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/users/$id')
    );

    if (response.statusCode == 200) {
      await fetchUsersAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}
//asesorias 
Future<void> fetchConsultanciesAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/consultancies'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListConsultancies(responseData["data"]);
    } else {
      throw Exception('Error al cargar asesorías: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar asesorías: $e');
  }
}

Future<bool> createConsultancyAPI(Map<String, dynamic> consultancyData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/consultancies'),
      headers: headers,
      body: jsonEncode(consultancyData)
    );

    if (response.statusCode == 201) {
      await fetchConsultanciesAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editConsultancyAPI(int id, Map<String, dynamic> consultancyData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/consultancies/$id'),
      headers: headers,
      body: jsonEncode(consultancyData)
    );

    if (response.statusCode == 200) {
      await fetchConsultanciesAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteConsultancyAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/consultancies/$id')
    );

    if (response.statusCode == 200) {
      await fetchConsultanciesAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

// categoria noticias
Future<void> fetchCategoriesNewsAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/categoriesNews'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListCategoriesNews(responseData["data"]);
    } else {
      throw Exception('Error al cargar categorías de noticias: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar categorías de noticias: $e');
  }
}

Future<bool> createCategoryNewsAPI(String name) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final data = {
      "name": name,
    };

    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/categoriesNews'),
      headers: headers,
      body: jsonEncode(data)
    );

    if (response.statusCode == 201) {
      await fetchCategoriesNewsAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editCategoryNewsAPI(int id, String newName) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final data = {
      "name": newName,
    };

    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/categoriesNews/$id'),
      headers: headers,
      body: jsonEncode(data)
    );

    if (response.statusCode == 200) {
      await fetchCategoriesNewsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteCategoryNewsAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/categoriesNews/$id')
    );

    if (response.statusCode == 200) {
      await fetchCategoriesNewsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }

}
//informacion
Future<void> fetchInformationSennovaAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/informationSennova'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListInformationSennova(responseData["data"]);
    } else {
      throw Exception('Error al cargar información Sennova: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar información Sennova: $e');
  }
}

Future<bool> createInformationSennovaAPI(Map<String, dynamic> data) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/informationSennova'),
      headers: headers,
      body: jsonEncode(data)
    );

    if (response.statusCode == 201) {
      await fetchInformationSennovaAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editInformationSennovaAPI(int id, Map<String, dynamic> data) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/informationSennova/$id'),
      headers: headers,
      body: jsonEncode(data)
    );

    if (response.statusCode == 200) {
      await fetchInformationSennovaAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteInformationSennovaAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/informationSennova/$id')
    );

    if (response.statusCode == 200) {
      await fetchInformationSennovaAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

// noticias
Future<void> fetchNewsAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/news'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListNews(responseData["data"]);
    } else {
      throw Exception('Error al cargar noticias: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar noticias: $e');
  }
}

Future<bool> createNewsAPI(Map<String, dynamic> newsData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/news'),
      headers: headers,
      body: jsonEncode(newsData)
    );

    if (response.statusCode == 201) {
      await fetchNewsAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editNewsAPI(int id, Map<String, dynamic> newsData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/news/$id'),
      headers: headers,
      body: jsonEncode(newsData)
    );

    if (response.statusCode == 200) {
      await fetchNewsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteNewsAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/news/$id')
    );

    if (response.statusCode == 200) {
      await fetchNewsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}
// lineas sennova
Future<void> fetchLinesSennovaAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/lineSennova'), 
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListLinesSennova(responseData["data"]);
    } else {
      throw Exception('Error al cargar líneas Sennova: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar líneas Sennova: $e');
  }
}

Future<bool> createLineSennovaAPI(Map<String, dynamic> lineData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/lineSennova'), 
      headers: headers,
      body: jsonEncode(lineData)
    );

    if (response.statusCode == 201) {
      await fetchLinesSennovaAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editLineSennovaAPI(int id, Map<String, dynamic> lineData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/lineSennova/$id'), 
      headers: headers,
      body: jsonEncode(lineData)
    );

    if (response.statusCode == 200) {
      await fetchLinesSennovaAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteLineSennovaAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/lineSennova/$id') 
    );

    if (response.statusCode == 200) {
      await fetchLinesSennovaAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}
//projecto sennova
Future<void> fetchProjectsSennovaAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/projectSennovas'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListProjectsSennova(responseData["data"]);
    } else {
      throw Exception('Error al cargar proyectos Sennova: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar proyectos Sennova: $e');
  }
}

Future<bool> createProjectSennovaAPI(Map<String, dynamic> projectData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/projectSennovas'),
      headers: headers,
      body: jsonEncode(projectData)
    );

    if (response.statusCode == 201) {
      await fetchProjectsSennovaAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editProjectSennovaAPI(int id, Map<String, dynamic> projectData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/projectSennovas/$id'),
      headers: headers,
      body: jsonEncode(projectData)
    );

    if (response.statusCode == 200) {
      await fetchProjectsSennovaAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteProjectSennovaAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/projectSennovas/$id')
    );

    if (response.statusCode == 200) {
      await fetchProjectsSennovaAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}
// projecto monitoria
Future<void> fetchProjectsMonitoringAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/projectsMonitoring'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListProjectsMonitoring(responseData["data"]);
    } else {
      throw Exception('Error al cargar monitoreo de proyectos: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar monitoreo de proyectos: $e');
  }
}

Future<bool> createProjectsMonitoringAPI(Map<String, dynamic> monitoringData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/projectsMonitoring'),
      headers: headers,
      body: jsonEncode(monitoringData)
    );

    if (response.statusCode == 201) {
      await fetchProjectsMonitoringAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editProjectsMonitoringAPI(int id, Map<String, dynamic> monitoringData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/projectsMonitoring/$id'),
      headers: headers,
      body: jsonEncode(monitoringData)
    );

    if (response.statusCode == 200) {
      await fetchProjectsMonitoringAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteProjectsMonitoringAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/projectsMonitoring/$id')
    );

    if (response.statusCode == 200) {
      await fetchProjectsMonitoringAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}
// tipo formulario
Future<void> fetchTypeFormsAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/typeForms'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListTypeForms(responseData["data"]);
    } else {
      throw Exception('Error al cargar tipos de formularios: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar tipos de formularios: $e');
  }
}

Future<bool> createTypeFormAPI(Map<String, dynamic> typeFormData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/typeForms'),
      headers: headers,
      body: jsonEncode(typeFormData)
    );

    if (response.statusCode == 201) {
      await fetchTypeFormsAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editTypeFormAPI(int id, Map<String, dynamic> typeFormData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/typeForms/$id'),
      headers: headers,
      body: jsonEncode(typeFormData)
    );

    if (response.statusCode == 200) {
      await fetchTypeFormsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteTypeFormAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/typeForms/$id')
    );

    if (response.statusCode == 200) {
      await fetchTypeFormsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

// encuesta satisfacción
Future<void> fetchSatisfactionSurveysAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/satisfactionSurveys'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListSatisfactionSurveys(responseData["data"]);
    } else {
      throw Exception('Error al cargar encuestas de satisfacción: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar encuestas de satisfacción: $e');
  }
}

Future<bool> createSatisfactionSurveyAPI(Map<String, dynamic> surveyData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/satisfactionSurveys'),
      headers: headers,
      body: jsonEncode(surveyData)
    );

    if (response.statusCode == 201) {
      await fetchSatisfactionSurveysAPI();
      return true;
    } else {
      return false;
    }
  } catch (e) {
    return false;
  }
}

Future<bool> editSatisfactionSurveyAPI(int id, Map<String, dynamic> surveyData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/satisfactionSurveys/$id'),
      headers: headers,
      body: jsonEncode(surveyData)
    );

    if (response.statusCode == 200) {
      await fetchSatisfactionSurveysAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteSatisfactionSurveyAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/satisfactionSurveys/$id')
    );

    if (response.statusCode == 200) {
      await fetchSatisfactionSurveysAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}
// formulario
Future<void> fetchApplicationFormsAPI() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/applicationForms'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final responseData = jsonDecode(response.body);
      final AppController appController = Get.find<AppController>();
      appController.setListApplicationForms(responseData["data"]);
    } else {
      throw Exception('Error al cargar formularios de aplicación: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error al cargar formularios de aplicación: $e');
  }
}



Future<bool> createApplicationFormAPI(Map<String, dynamic> applicationFormData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/applicationForms'),
      headers: headers,
      body: jsonEncode(applicationFormData)
    );

    print('📤 Status Code: ${response.statusCode}');
    print('📤 Response Body: ${response.body}');

    if (response.statusCode == 201) {
      await fetchApplicationFormsAPI();
      return true;
    } else {
      // MOSTRAR EL ERROR ESPECÍFICO DE LA API
      final errorData = jsonDecode(response.body);
      final errorMessage = errorData['message'] ?? 'Error desconocido';
      print('❌ Error de API: $errorMessage');
      return false;
    }
  } catch (e) {
    print('❌ Error en createApplicationFormAPI: $e');
    return false;
  }
}

Future<bool> editApplicationFormAPI(int id, Map<String, dynamic> applicationFormData) async {
  try {
    final headers = {'Content-Type': 'application/json'};
    final response = await http.put(
      Uri.parse('$baseUrl/api/v1/applicationForms/$id'),
      headers: headers,
      body: jsonEncode(applicationFormData)
    );

    if (response.statusCode == 200) {
      await fetchApplicationFormsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<bool> deleteApplicationFormAPI(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('$baseUrl/api/v1/applicationForms/$id')
    );

    if (response.statusCode == 200) {
      await fetchApplicationFormsAPI();
      return true;
    }
    return false;
  } catch (e) {
    return false;
  }
}

Future<Map<String, dynamic>?> getProjectsMonitoringByUserIdAPI(int userId) async {
  try {
    print('🔍 Buscando proyecto para usuario ID: $userId');
    
    final response = await http.get(
      Uri.parse('$baseUrl/api/v1/projectsMonitoring/user/$userId'),
      headers: {'Content-Type': 'application/json'},
    );

    print('📡 Response Status: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);
      print('✅ Respuesta completa: $responseData');
      
      if (responseData["status"] == "OK") {
        final dynamic data = responseData["data"];
        
        if (data != null) {
          // Tu API ahora devuelve un objeto directo, no una lista
          print('📋 Tipo de data: ${data.runtimeType}');
          print('📋 Fase: ${data['phase']}');
          print('📋 Estado: ${data['state']}');
          
          return Map<String, dynamic>.from(data);
        }
      } else if (responseData["status"] == "NOT_FOUND") {
        print('ℹ️ No se encontró proyecto para el usuario');
        return null;
      }
    } else if (response.statusCode == 404) {
      print('ℹ️ No se encontró proyecto (404)');
      return null;
    }
    
    return null;
  } catch (e) {
    print('❌ Error en getProjectsMonitoringByUserIdAPI: $e');
    return null;
  }
}