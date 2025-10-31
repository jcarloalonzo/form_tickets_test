import 'package:flutter/material.dart';
import 'package:form_prueba/app/presentation/pages/form/form_page.dart';
import 'package:form_prueba/app/presentation/pages/tickets/tickets_page.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const String route = '/home_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla de inicio')),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            ElevatedButton(
              onPressed: () => context.push(FormPage.route),
              child: const Text('Formulario'),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () => context.push(TicketsPage.route),
              child: const Text('Lista de tickets'),
            ),
          ],
        ),
      ),
    );
  }
}
