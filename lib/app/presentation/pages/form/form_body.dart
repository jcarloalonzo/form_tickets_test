import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/presentation/blocs/form/form_cubit.dart';
import 'package:form_prueba/app/presentation/pages/ticket_created/ticket_created_page.dart';
import 'package:go_router/go_router.dart';

class FormBody extends StatefulWidget {
  const FormBody({super.key});

  @override
  State<FormBody> createState() => _FormBodyState();
}

class _FormBodyState extends State<FormBody> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _userIdTextController;
  late TextEditingController _titleTextController;
  late TextEditingController _bodyTextController;

  @override
  void initState() {
    _userIdTextController = TextEditingController();
    _titleTextController = TextEditingController();
    _bodyTextController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _userIdTextController.dispose();
    _titleTextController.dispose();
    _bodyTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isSubmitting = context.watch<FormCubit>().state.isSubmitting;
    final FormCubit formCubit = context.read<FormCubit>();
    return AbsorbPointer(
      absorbing: isSubmitting,
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _userIdTextController,
                onChanged: formCubit.onChangeUserId,
                // autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: false,
                  signed: false,
                ),
                decoration: InputDecoration(labelText: 'User Id'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El user Id no puede ser vacio';
                  }

                  if (int.tryParse(value) == null) {
                    return 'El user Id debe ser un numero entero';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _titleTextController,
                onChanged: formCubit.onChangeTitle,
                // autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El title no puede ser vacio.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _bodyTextController,
                onChanged: formCubit.onChangeBody,
                // autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: InputDecoration(labelText: 'Body'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El body no puede ser vacio.';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _onSubmit,
                child: isSubmitting
                    ? SizedBox(
                        height: 15,
                        width: 15,
                        child: CircularProgressIndicator(),
                      )
                    : const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSubmit() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor corrija los errores del formulario'),
        ),
      );
      return;
    }
    final Ticket? ticket = await context.read<FormCubit>().onSubmit();
    if (!mounted) return;
    if (ticket == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Error al crear el ticket')));
      return;
    }
    context.push(TicketCreatedPage.route, extra: ticket);
    _cleanControllers();
  }

  void _cleanControllers() {
    _formKey.currentState?.reset();
    _userIdTextController.clear();
    _titleTextController.clear();
    _bodyTextController.clear();
    setState(() {});
  }
}
