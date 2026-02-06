import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/tontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class UploadTontine implements UseCase<tontine,UploadTontineParams>{
  final OperationRepository operationRepository;
  UploadTontine(this.operationRepository);
  @override
  Future<Either<Failure, tontine>> call(UploadTontineParams params) async {
    return operationRepository.uploadTontine(posterId: params.posterId, amount: params.amount, penalty: params.penalty);
  }

}

class UploadTontineParams{
  final double amount;
  final String posterId;
  final double penalty;

  UploadTontineParams({ required this.amount,required this.posterId, required this.penalty});
}
