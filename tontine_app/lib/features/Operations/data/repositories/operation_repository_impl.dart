import 'package:fpdart/fpdart.dart';
import 'package:realtime_client/src/realtime_presence.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/network/connection_checker.dart';
import 'package:tontine_app/features/Operations/data/datasources/operation_local_data_source.dart';
import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';
import 'package:tontine_app/features/Operations/domain/entities/tontine.dart';
import 'package:tontine_app/features/Operations/domain/repository/operation_repository.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/error/exceptions.dart';
import '../datasources/operation_remote_data_source.dart';
import '../models/LargeTontineModel.dart';
import '../models/PresenceModel.dart';
import '../models/TontineModel.dart';

class OperationRepositoryImpl implements OperationRepository{
  final OperationRemoteDataSource operationRemoteDataSource ;
  final OperationLocalDataSource operationLocalDataSource;
  final ConnectionChecker connectionChecker;

  OperationRepositoryImpl(this.operationRemoteDataSource,
      this.operationLocalDataSource, this.connectionChecker);



  @override
  Future<Either<Failure, List<LargeTontine>>> getAllLargeTontine() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final largeTontines = operationLocalDataSource.loadLargeTontines();
        return right(largeTontines);
      }
      final largeTontines = await operationRemoteDataSource.getAllLargeTontine();
      operationLocalDataSource.uploadLocalLargeTontine(largeTontine: largeTontines);
      return right(largeTontines);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Presence>>> getAllPresence() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final presences = operationLocalDataSource.loadPresences();
        return right(presences.cast<Presence>());
      }
      final presences = await operationRemoteDataSource.getAllPresence();
      operationLocalDataSource.uploadLocalPresence(presence: presences);
      return right(presences.cast<Presence>());
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<tontine>>> getAllTontine()async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final Tontines = operationLocalDataSource.loadTontines();
        return right(Tontines);
      }
      final Tontines = await operationRemoteDataSource.getAllTontine();
      operationLocalDataSource.uploadLocalTontine(tontine: Tontines);
      return right(Tontines);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, LargeTontine>> uploadLargeTontine({required String posterId, required double amount, required double penalty}) async{
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      LargeTontineModel tontineLargeModel = LargeTontineModel(
        idl: const Uuid().v1(),
        amount: amount,
        penalty: penalty,

        time: DateTime.now().toString(), iduser: posterId,
      );



      final uploadedLargeTontine = await operationRemoteDataSource.uploadLargeTontine(tontineLargeModel);
      return right(uploadedLargeTontine );
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, Presence>> uploadPresence({required String posterId, required double amount, required double penalty})async {

    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      PresenceModel presenceModel = PresenceModel(
        idp: const Uuid().v1(),
        amount: amount,
        penalty: penalty,

        time: DateTime.now().toString(), iduser: posterId,
      );



      final uploadedPresence = await operationRemoteDataSource.uploadPresence(presenceModel);
      return right(uploadedPresence as Presence);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, tontine>> uploadTontine({required String posterId, required double amount, required double penalty}) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      TontineModel tontineModel = TontineModel(
        idt: const Uuid().v1(),
        amount: amount,
        penalty: penalty,

        time: DateTime.now().toString(), iduser: posterId,
      );



      final uploadedTontine = await operationRemoteDataSource.uploadTontine(tontineModel);
      return right(uploadedTontine as tontine);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<LargeTontine>>> getLargeTontineId({required String posterId}) async{
    try {
      if (!await (connectionChecker.isConnected)) {
        final largeTontine = operationLocalDataSource.getLocalLargeTontineById(id: posterId);
        return right(largeTontine as List<LargeTontine>);
      }
      final largeTontine = await operationRemoteDataSource.getLargeTontineById(posterId);
      operationLocalDataSource.getLocalLargeTontineById(id: posterId);
      return right(largeTontine);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Presence>>> getPresenceId({required String posterId})async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final presence = operationLocalDataSource.getLocalPresenceById(id: posterId);
        return right(presence as List<Presence>);
      }
      final presence = await operationRemoteDataSource.getPresenceById(posterId);
      operationLocalDataSource.getLocalPresenceById(id: posterId);
      return right(presence as List<Presence>);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<tontine>>> getTontineId({required String posterId}) async{
    try {
      if (!await (connectionChecker.isConnected)) {
        final Tontine = operationLocalDataSource.getLocalTontineById(id: posterId);
        return right(Tontine as List<tontine>);
      }
      final Tontine = await operationRemoteDataSource.getTontineById(posterId);
      operationLocalDataSource.getLocalTontineById(id: posterId);
      return right(Tontine);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
  
}