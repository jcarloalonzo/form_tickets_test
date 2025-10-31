import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/domain/usecase/params/create_ticket_params.dart';
import 'package:form_prueba/core/either/either.dart';

abstract class FormRepository {
  Future<Either<String, Ticket>> createTicket({
    required CreateTicketParams params,
  });
  Future<Either<String, List<Ticket>>> getTickets();
}
