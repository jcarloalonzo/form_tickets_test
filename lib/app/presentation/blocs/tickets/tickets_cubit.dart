import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/domain/usecase/get_tickets_usecase.dart';
import 'package:form_prueba/core/either/either.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tickets_cubit.freezed.dart';
part 'tickets_state.dart';

class TicketsCubit extends Cubit<TicketsState> {
  TicketsCubit({required GetTicketsUsecase getTicketsUsecase})
    : _getTicketsUsecase = getTicketsUsecase,
      super(TicketsState.initial());
  final GetTicketsUsecase _getTicketsUsecase;

  void init() => loadTickets();

  void loadTickets() async {
    try {
      emit(TicketsState.loading());
      final response = await _getTicketsUsecase.call();
      response.when(
        left: (failure) {
          emit(TicketsState.error(error: failure));
        },
        right: (tickets) {
          emit(TicketsState.loaded(tickets: tickets));
        },
      );
    } catch (e) {
      emit(
        TicketsState.error(
          error: 'Ocurrio un error interno, intente nuevamente',
        ),
      );
    }
  }
}
