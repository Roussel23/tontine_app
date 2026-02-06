import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class GetLargeTontineById implements UseCase<List<LargeTontine>, GetLargeTontineByIdParams> {
  final OperationRepository operationRepository;
  GetLargeTontineById(this.operationRepository);
  @override
  Future<Either<Failure, List<LargeTontine>>> call(GetLargeTontineByIdParams params) async{
    return await operationRepository.getLargeTontineId(posterId: params.id);
  }
  
}

class GetLargeTontineByIdParams{
  final String id;

  GetLargeTontineByIdParams({ required this.id});
}