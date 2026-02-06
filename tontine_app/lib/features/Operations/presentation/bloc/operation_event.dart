part of 'operation_bloc.dart';


@immutable
sealed class OperationEvent {}

final class PresenceUpload extends OperationEvent {
  final String posterId;
  final double amount;
  final double penalty;

  PresenceUpload({
    required this.posterId,
    required this.amount,
    required this.penalty,

  });
}

final class PresenceByIdUpload extends OperationEvent {
  final String id;


  PresenceByIdUpload({
    required this.id,

  });
}

final class PresenceFetchAllPresences extends OperationEvent {}


final class TontineUpload extends OperationEvent {
  final String posterId;
  final double amount;
  final double penalty;

  TontineUpload({
    required this.posterId,
    required this.amount,
    required this.penalty,

  });
}

final class TontineByIdUpload extends OperationEvent {
  final String id;


  TontineByIdUpload({
    required this.id,

  });
}

final class TontineFetchAllTontines extends OperationEvent {}


final class LargeTontineUpload extends OperationEvent {
  final String posterId;
  final double amount;
  final double penalty;

  LargeTontineUpload({
    required this.posterId,
    required this.amount,
    required this.penalty,

  });
}

final class LargeTontineByIdUpload extends OperationEvent {
  final String id;


  LargeTontineByIdUpload({
    required this.id,

  });
}

final class LargeTontineFetchAllLargeTontines extends OperationEvent {}




