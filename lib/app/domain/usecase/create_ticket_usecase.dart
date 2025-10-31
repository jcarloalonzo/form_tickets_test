import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/domain/repository/form_repository.dart';
import 'package:form_prueba/app/domain/usecase/params/create_ticket_params.dart';
import 'package:form_prueba/core/either/either.dart';

class CreateTicketUsecase {
  CreateTicketUsecase({required FormRepository repository})
    : _repository = repository;

  final FormRepository _repository;
  Future<Either<String, Ticket>> call({
    required CreateTicketParams params,
  }) async {
    return _repository.createTicket(params: params);
  }
}
