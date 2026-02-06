import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Operations/domain/entities/presence.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';

class GetAllPresence implements UseCase<List<Presence>, NoParams> {
  final OperationRepository operationRepository;
  GetAllPresence(this.operationRepository);
  @override
  Future<Either<Failure, List<Presence>>> call(NoParams params) async {
    return await operationRepository.getAllPresence();
  }

}