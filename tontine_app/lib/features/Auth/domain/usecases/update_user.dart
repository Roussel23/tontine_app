import 'package:tontine_app/core/common/entities/user.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
class UpdateUser implements UseCase<UserEntity, UpdateUserParams> {
  final AuthRepository authRepository;
  const UpdateUser(this.authRepository);

  @override
  Future<Either<Failure, UserEntity>> call(UpdateUserParams params) async {
    return await authRepository.Update(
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

class UpdateUserParams {
  final String? username;
  final String? email;
  final String? password;
  final imageUrl;
  final String? address;
  final String? contact;
  final String? status;
  UpdateUserParams({
    this.username,
    this.email,
    this.password,
    String? this.imageUrl,
    this.address,
    this.contact,
    this.status,
  });
}
