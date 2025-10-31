import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_prueba/app/presentation/blocs/tickets/tickets_cubit.dart';
import 'package:form_prueba/app/presentation/pages/tickets/tickets_body.dart';
import 'package:form_prueba/core/service_locator/service_locator.dart';
import 'package:form_prueba/shared/presentation/widgets/error_screen.dart';
import 'package:form_prueba/shared/presentation/widgets/loading_screen.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});
  static const String route = '/tickets_page';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<TicketsCubit>()
            ..init(), // Metodo init donde inicializamos la carga de tickets
      child: _Screen(),
    );
  }
}

class _Screen extends StatelessWidget {
  const _Screen();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tickets')),
      body: BlocBuilder<TicketsCubit, TicketsState>(
        builder: (context, state) {
          return state.when(
            initial: () => SizedBox(),
            loading: () => LoadingScreen(),
            loaded: (tickets) => TicketsBody(tickets: tickets),
            error: (error) => ErrorScreen(
              error: error,
              onRetry: context.read<TicketsCubit>().init,
            ),
          );
        },
      ),
    );
  }
}
