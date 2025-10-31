import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket.freezed.dart';

@freezed
sealed class Ticket with _$Ticket {
  factory Ticket({
    required int id,
    required int userId,
    required String title,
    required String body,
  }) = _Ticket;
}
