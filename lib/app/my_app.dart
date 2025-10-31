import 'package:flutter/material.dart';
import 'package:form_prueba/core/routes/routes.dart';
import 'package:form_prueba/core/theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: MaterialApp.router(
        title: 'Form Prueba',
        debugShowCheckedModeBanner: false, // Desactivar banner de debug
        routerConfig: appRoute,
        theme: AppTheme.light,
      ),
    );
  }
}
