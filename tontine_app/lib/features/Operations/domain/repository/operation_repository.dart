import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';
import 'package:tontine_app/features/Operations/domain/entities/tontine.dart';

abstract interface class OperationRepository{
  Future<Either<Failure, Presence>>uploadPresence({
    required String posterId,
    required double amount,
    required double penalty
  });
  Future<Either<Failure, List<Presence>>> getAllPresence();

  Future<Either<Failure, tontine>>uploadTontine({
    required String posterId,
    required double amount,
    required double penalty
  });
  Future<Either<Failure, List<tontine>>> getAllTontine();

  Future<Either<Failure, LargeTontine>>uploadLargeTontine({
    required String posterId,
    required double amount,
    required double penalty
  });
  Future<Either<Failure, List<LargeTontine>>> getAllLargeTontine();

  Future<Either<Failure, List<Presence>>>getPresenceId({
    required String posterId,

  });

  Future<Either<Failure, List<tontine>>>getTontineId({
    required String posterId,

  });
  Future<Either<Failure, List<LargeTontine>>>getLargeTontineId({
    required String posterId,

  });
}