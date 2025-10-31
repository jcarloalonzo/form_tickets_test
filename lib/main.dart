import 'package:flutter/material.dart';
import 'package:form_prueba/app/my_app.dart';
import 'package:form_prueba/core/service_locator/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inyección de dependencias de la app
  await init();
  return runApp(const MyApp());
}
