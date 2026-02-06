import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class GetPresenceById implements UseCase<List<Presence>, GetPresenceByIdParams> {

  final OperationRepository operationRepository;
  GetPresenceById(this.operationRepository);
  @override
  Future<Either<Failure, List<Presence>>> call(GetPresenceByIdParams params) async {
    return await operationRepository.getPresenceId(posterId: params.id);
  }

}
class GetPresenceByIdParams{
  final String id;

  GetPresenceByIdParams({ required this.id});
}