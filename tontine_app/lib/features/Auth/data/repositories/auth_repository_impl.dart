import "package:tontine_app/core/common/entities/user.dart";
import "package:tontine_app/core/constants/constants.dart";
import "package:tontine_app/core/error/exceptions.dart";
import "package:tontine_app/core/error/failure.dart";
import "package:tontine_app/core/network/connection_checker.dart";
import "package:tontine_app/features/Auth/data/datasources/database/database_user.dart";
import "package:tontine_app/features/Auth/data/models/user_model.dart";
import "package:tontine_app/features/Auth/domain/repository/auth_repository.dart";

import "../datasources/auth_remote_data_source.dart";
import 'package:fpdart/fpdart.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final ConnectionChecker connectionChecker;
  final UserDataBase userDataBase;

  const AuthRepositoryImpl(
    this.remoteDataSource,
    this.connectionChecker,
    this.userDataBase,
  );

  @override
  Future<Either<Failure, UserEntity>> currentUser() async {
    try {
      // if (!await (connectionChecker.isConnected)) {
      //   var user = await userDataBase.getUserData();
      //
      //   if (user == null) {
      //     return left(Failure('User not logged in!'));
      //   }
      //   // return Right( user.//then((value) =>
      //   //  {
      //   if (user!.imageUrl != null) {
      //     Right(UserModel(
      //         idUser: user!.idUser,
      //         username: user!.username,
      //         email: user!.email,
      //         address: user!.address,
      //         contact: user!.contact,
      //         status: user!.status,
      //         imageUrl: user!.imageUrl));
      //   } else {
      //     Right(UserModel(
      //         idUser: user!.idUser,
      //         username: user!.username,
      //         email: user!.email,
      //         address: user!.address,
      //         contact: user!.contact,
      //         status: user!.status,
      //         imageUrl: user!.imageUrl));
      //   }
      // }

      final user = await remoteDataSource.getCurrentUserData();
      if (user == null) {
        return left(Failure('User not logged in!'));
      }

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await remoteDataSource.login(
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, UserEntity>> signUp({
    required String username,
    required String email,
    required String password,
    String? imageUrl,
    required String address,
    required String contact,
    required String status,
  }) async {
    return _getUser(
      () async => await remoteDataSource.signUp(
          username: username,
          email: email,
          password: password,
          imageUrl: imageUrl,
          address: address,
          contact: contact,
          status: status),
    );
  }

  Future<Either<Failure, UserEntity>> _getUser(
    Future<UserEntity> Function() fn,
  ) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      final user = await fn();

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  //A REVOIR sur le type retour

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      final message = await remoteDataSource.logout();

      return right(message);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> Update(
      {String? username,
      String? email,
      String? password,
      String? imageUrl,
      String? address,
      String? contact,
      String? status}) {
    return _getUser(
      () async => await remoteDataSource.updateUser(
          username: username,
          email: email,
          password: password,
          imageUrl: imageUrl,
          address: address,
          contact: contact,
          status: status),
    );
  }

  @override
  Future<Either<Failure, UserEntity>> getUserById(
      {required String iduser}) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final user = await userDataBase.getUser(iduser);
        return right(user as UserEntity);
      }
      final user = await remoteDataSource.geUserById(iduser);
      await userDataBase.saveItemInLocalStorage("id", iduser);
      return right(user as UserEntity);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUser() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final user = await userDataBase.getUserData();
        return right(user as UserEntity);
      }
      final user = await remoteDataSource.getCurrentUserData();
      return right(user as UserEntity);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
