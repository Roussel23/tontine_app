import 'package:fpdart/src/either.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class UploadLargeTontine implements UseCase<LargeTontine,UploadLargeTontineParams>{
  final OperationRepository operationRepository;
  UploadLargeTontine(this.operationRepository);
  @override
  Future<Either<Failure, LargeTontine>> call(UploadLargeTontineParams params) async {
    return operationRepository.uploadLargeTontine(posterId: params.posterId, amount: params.amount, penalty: params.penalty);
  }

}

class UploadLargeTontineParams{
  final double amount;
  final String posterId;
  final double penalty;

  UploadLargeTontineParams({ required this.amount,required this.posterId, required this.penalty});
}
