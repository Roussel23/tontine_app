import "package:fpdart/fpdart.dart";
import "package:tontine_app/core/common/entities/user.dart";
import "package:tontine_app/core/error/failure.dart";

abstract interface class AuthRepository {
  Future<Either<Failure, UserEntity>> signUp({
    required String username,
    required String email,
    required String password,
    String? imageUrl,
    required String address,
    required String contact, required String status,
  });


  Future<Either<Failure, UserEntity>> Update({
     String? username,
     String? email,
     String? password,
    String? imageUrl,
    String? address,
     String? contact,  String? status,
  });
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserEntity>> currentUser();
  Future<Either<Failure, UserEntity>> getUser();
  Future<Either<Failure,void>> logout();

  Future<Either<Failure, UserEntity>> getUserById({required String iduser});

}
