import 'package:form_prueba/core/either/either.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/domain/repository/form_repository.dart';

class GetTicketsUsecase {
  GetTicketsUsecase({required FormRepository repository})
     : _repository = repository;
  
  final FormRepository _repository;
  Future<Either<String, List<Ticket>>> call() {
    return _repository.getTickets();
  }
}