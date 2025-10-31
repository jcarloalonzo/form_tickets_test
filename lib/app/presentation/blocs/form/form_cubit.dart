import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/domain/usecase/create_ticket_usecase.dart'
    show CreateTicketUsecase, CreateTicketParams;
import 'package:form_prueba/app/domain/usecase/params/create_ticket_params.dart';
import 'package:form_prueba/app/presentation/blocs/form/form_state.dart';
import 'package:form_prueba/core/either/either.dart';

class FormCubit extends Cubit<FormState> {
  FormCubit({required CreateTicketUsecase createTicketUsecase})
    : _createTicketUsecase = createTicketUsecase,
      super(FormState.initial());
  final CreateTicketUsecase _createTicketUsecase;

  void onChangeUserId(String userId) {
    emit(state.copyWith(userId: userId));
  }

  void onChangeTitle(String title) {
    emit(state.copyWith(title: title));
  }

  void onChangeBody(String body) {
    emit(state.copyWith(body: body));
  }

  Future<Ticket?> onSubmit() async {
    try {
      emit(state.copyWith(isSubmitting: true));
      final response = await _createTicketUsecase(
        params: CreateTicketParams(
          userId: int.parse(state.userId),
          title: state.title,
          body: state.body,
        ),
      );
      emit(state.copyWith(isSubmitting: false));
      return response.when(
        left: (failure) {
          return null;
        },
        right: (Ticket ticketCreated) {
          return ticketCreated;
        },
      );
    } catch (e) {
      emit(state.copyWith(isSubmitting: false));
      return null;
    }
  }
}
