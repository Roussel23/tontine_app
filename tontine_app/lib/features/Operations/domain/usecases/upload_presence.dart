import 'package:fpdart/src/either.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class UploadPresence implements UseCase<Presence,UploadPresenceParams>{
  final OperationRepository operationRepository;
  UploadPresence(this.operationRepository);
  @override
  Future<Either<Failure, Presence>> call(UploadPresenceParams params) async {
    return operationRepository.uploadPresence(posterId: params.posterId, amount: params.amount, penalty: params.penalty);
  }

}

class UploadPresenceParams{
  final double amount;
  final String posterId;
  final double penalty;

  UploadPresenceParams({ required this.amount,required this.posterId, required this.penalty});
}
