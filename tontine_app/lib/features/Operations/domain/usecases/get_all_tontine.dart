import 'package:fpdart/src/either.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/tontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class GetAllTontine implements UseCase<List<tontine>, NoParams> {
  final OperationRepository operationRepository;
  GetAllTontine(this.operationRepository);
  @override
  Future<Either<Failure, List<tontine>>> call(NoParams params) async {
    return await operationRepository.getAllTontine();
  }

}