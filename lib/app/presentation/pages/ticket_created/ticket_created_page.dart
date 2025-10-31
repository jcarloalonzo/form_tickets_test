import 'package:flutter/material.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/presentation/pages/ticket_created/ticket_created_body.dart';

class TicketCreatedPage extends StatelessWidget {
  const TicketCreatedPage({super.key, required this.ticket});
  final Ticket ticket;
  static const String route = '/ticket_created_page';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ticket creado')),
      body: TicketCreatedBody(ticket: ticket),
    );
  }
}
