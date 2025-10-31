import 'package:form_prueba/app/data/model/ticket_model.dart';
import 'package:form_prueba/app/domain/usecase/params/create_ticket_params.dart';
import 'package:form_prueba/core/either/either.dart';

abstract class FormDatasource {
  Future<Either<String, TicketModel>> createTicket({
    required CreateTicketParams params,
  });
  Future<Either<String, List<TicketModel>>> getTickets();
}
