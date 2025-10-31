part of 'tickets_cubit.dart';

@freezed
class TicketsState with _$TicketsState {
  const factory TicketsState.initial() = _Initial;
  const factory TicketsState.loading() = _Loading;
  const factory TicketsState.loaded({required List<Ticket> tickets}) = _Loaded;
  const factory TicketsState.error({required String error}) = _Error;
}
