import 'package:fpdart/src/either.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/tontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class GetTontineById implements UseCase<List<tontine>, GetTontineByIdParams>{
  final OperationRepository operationRepository;
  GetTontineById(this.operationRepository);

  @override
  Future<Either<Failure, List<tontine>>> call(GetTontineByIdParams params) async{
   return await operationRepository.getTontineId(posterId:params.id);
  }
  
}



class GetTontineByIdParams{
  final String id;

  GetTontineByIdParams({ required this.id});
}