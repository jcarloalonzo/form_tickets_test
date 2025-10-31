import 'package:flutter/material.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/presentation/pages/tickets/components/ticket_card.dart';

class TicketsBody extends StatelessWidget {
  const TicketsBody({super.key, required this.tickets});
  final List<Ticket> tickets;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final Ticket ticket = tickets[index];
        return TicketCard(ticket: ticket);
      },
      itemCount: tickets.length,
    );
  }
}

