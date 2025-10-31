import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_prueba/app/presentation/blocs/form/form_cubit.dart';
import 'package:form_prueba/app/presentation/pages/form/form_body.dart';
import 'package:form_prueba/core/service_locator/service_locator.dart';

class FormPage extends StatelessWidget {
  const FormPage({super.key});
  static const String route = '/form_page';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FormCubit>(),
      child: _Screen(),
    );
  }
}

class _Screen extends StatelessWidget {
  const _Screen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario prueba')),
      body: FormBody(),
    );
  }
}
