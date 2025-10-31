import 'dart:convert';
import 'dart:io';

import 'package:form_prueba/app/data/model/ticket_model.dart';
import 'package:form_prueba/app/domain/datasources/form_datasource.dart';
import 'package:form_prueba/app/domain/usecase/params/create_ticket_params.dart';
import 'package:form_prueba/core/either/either.dart';
import 'package:http/http.dart' as http;

class FormDatasourceImpl implements FormDatasource {
  @override
  Future<Either<String, TicketModel>> createTicket({
    required CreateTicketParams params,
  }) async {
    try {
      final http.Response response = await http.post(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json; charset=UTF-8',
        },
        body: jsonEncode(params.toJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final decodedJson = jsonDecode(response.body);
        final TicketModel ticket = TicketModel.fromJson(decodedJson);
        return Either.right(ticket);
      }

      return Either.left('Error al crear el ticket: ${response.statusCode}');
    } catch (e) {
      return Either.left('Ocurrió un error al crear el ticket: $e');
    }
  }

  @override
  Future<Either<String, List<TicketModel>>> getTickets() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json; charset=UTF-8',
        },
      );

      final List<dynamic> decodedJson =
          jsonDecode(response.body) as List<dynamic>;
      final List<TicketModel> tickets = decodedJson
          .map((e) => TicketModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return Either.right(tickets);
    } catch (e) {
      return Either.left('Ocurrió un error al crear el ticket');
    }
  }
}
