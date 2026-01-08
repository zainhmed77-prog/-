
import 'package:cartools/Login/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'تاجير السيارات',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home:  LoginPage(),
      locale: const Locale('ar'), // تعيين اللغة العربية
      textDirection: TextDirection.rtl, // النص من اليمين لليسار
    );
  }
}