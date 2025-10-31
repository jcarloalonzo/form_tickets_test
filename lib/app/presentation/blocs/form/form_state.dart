import 'package:freezed_annotation/freezed_annotation.dart';

part 'form_state.freezed.dart';

@freezed
sealed class FormState with _$FormState {
  const factory FormState.initial({
    @Default('') String userId,
    @Default('') String title,
    @Default('') String body,
    @Default(false) bool isSubmitting,
  }) = _Initial;
}
