import 'package:fpdart/src/either.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class GetAllLargeTontine implements UseCase<List<LargeTontine>, NoParams> {

  final OperationRepository operationRepository;
  GetAllLargeTontine(this.operationRepository);
  @override
  Future<Either<Failure, List<LargeTontine>>> call(NoParams params) async {
    return await operationRepository.getAllLargeTontine();
  }

}