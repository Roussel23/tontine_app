import 'package:tontine_app/core/common/entities/user.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
class UserSignUp implements UseCase<UserEntity, UserSignUpParams> {
  final AuthRepository authRepository;
  const UserSignUp(this.authRepository);

  @override
  Future<Either<Failure, UserEntity>> call(UserSignUpParams params) async {
    return await authRepository.signUp(
      username: params.username,
     email: params.email,
      password: params.password,
      imageUrl: params.imageUrl,
      address: params.address,
      contact: params.contact,
      status: params.status,
    );
  }
}

class UserSignUpParams {
  final String username;
  final String email;
  final String password;
  final imageUrl;
  final String address;
  final String contact;
  final String status;
  UserSignUpParams({
    required this.username,
    required this.email,
    required this.password,
    String? this.imageUrl,
    required this.address,
    required this.contact,
    required this.status,
  });
}
