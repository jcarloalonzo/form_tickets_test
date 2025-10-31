import 'package:flutter/material.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/core/theme/tokens/app_tokens.dart';


class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.ticket,
  });

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
    
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(label: Text('ID: ${ticket.id}')),
                Chip(label: Text('User ID: ${ticket.userId}')),
              ],
            ),  
            Text(
              ticket.title,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold,color: Colors.deepPurpleAccent),
            ),
            SizedBox(height: 8.0),
            Text(
              ticket.body,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}