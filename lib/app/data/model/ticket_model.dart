import 'dart:convert';

import 'package:form_prueba/app/domain/entities/ticket.dart';

class TicketModel {
  TicketModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory TicketModel.fromRawJson(String str) =>
      TicketModel.fromJson(json.decode(str));

  factory TicketModel.fromJson(Map<String, dynamic> json) => TicketModel(
    userId: json['userId'] as int,
    id: json['id'] as int,
    title: json['title'] as String,
    body: json['body'] as String,
  );
  final int userId;
  final int id;
  final String title;
  final String body;

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'id': id,
    'title': title,
    'body': body,
  };

  Ticket toEntity() {
    return Ticket(id: id, userId: userId, title: title, body: body);
  }
}
