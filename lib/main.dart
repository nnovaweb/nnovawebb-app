import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nnovaweb_app/controllers/app_controller.dart';
import 'package:nnovaweb_app/views/interface/home_page_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Get.put(AppController());
    
    return GetMaterialApp(
      title: 'NnovaWeb',
      theme: ThemeData(
        primaryColor: const Color.fromARGB(24, 8, 0, 63),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          background: Colors.white,
          onBackground: Colors.black,
        ),
      ),
      home: const HomePageWidget(),
      debugShowCheckedModeBanner: false,
    );
  }
}