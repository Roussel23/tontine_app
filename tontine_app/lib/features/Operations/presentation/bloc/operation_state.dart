part of 'operation_bloc.dart';



@immutable
sealed class OperationState {}

final class OperationInitial extends OperationState {}

final class OperationLoading extends OperationState {}

final class OperationFailure extends OperationState {
  final String error;
  OperationFailure(this.error);
}

final class OperationUploadSuccess extends OperationState {}

final class PresencesDisplaySuccess extends OperationState {
  final List<presence> presences;
  PresencesDisplaySuccess(this.presences);
}

final class TontinesDisplaySuccess extends OperationState {
  final List<tontine> tontines;
  TontinesDisplaySuccess(this.tontines);
}

final class LargeTontinesDisplaySuccess extends OperationState {
  final List<LargeTontine> largeTontine;
  LargeTontinesDisplaySuccess({required this.largeTontine});
}
