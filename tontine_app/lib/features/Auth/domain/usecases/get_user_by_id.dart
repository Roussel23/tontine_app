import 'package:tontine_app/core/common/entities/user.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
class GetUserById implements UseCase<UserEntity, GetUserByIdParams> {
  final AuthRepository authRepository;
  const GetUserById(this.authRepository);

  @override
  Future<Either<Failure, UserEntity>> call(GetUserByIdParams params) async {
    return await authRepository.getUserById(
      iduser: params.id,
    );
  }
}

class GetUserByIdParams {
  final String id;

  GetUserByIdParams({
    required this.id,

  });
}
