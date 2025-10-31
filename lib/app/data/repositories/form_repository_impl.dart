import 'package:form_prueba/app/data/model/ticket_model.dart';
import 'package:form_prueba/app/domain/datasources/form_datasource.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/domain/repository/form_repository.dart';
import 'package:form_prueba/app/domain/usecase/params/create_ticket_params.dart';
import 'package:form_prueba/core/either/either.dart';

class FormRepositoryImpl implements FormRepository {
  FormRepositoryImpl({required FormDatasource datasource})
    : _datasource = datasource;
  final FormDatasource _datasource;
  @override
  Future<Either<String, Ticket>> createTicket({
    required CreateTicketParams params,
  }) async {
    final Either<String, TicketModel> response = await _datasource.createTicket(
      params: params,
    );
    return response.when(
      left: (String failure) => Either.left(failure),
      right: (TicketModel value) {
        return Either.right(value.toEntity());
      },
    );
  }

  @override
  Future<Either<String, List<Ticket>>> getTickets() async {
    final Either<String, List<TicketModel>> response = await _datasource
        .getTickets();
    return response.when(
      left: (String failure) => Either.left('Ocurrio un error'),
      right: (List<TicketModel> value) {
        return Either.right(
          value.map((TicketModel e) => e.toEntity()).toList(),
        );
      },
    );
  }
}
