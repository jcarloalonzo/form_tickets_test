import 'package:flutter/material.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/presentation/pages/tickets/components/ticket_card.dart';

class TicketCreatedBody extends StatelessWidget {
  const TicketCreatedBody({super.key, required this.ticket});
  final Ticket ticket;
  @override
  Widget build(BuildContext context) {
    return Column(children: [TicketCard(ticket: ticket)]);
  }
}
