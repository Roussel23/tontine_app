
import 'package:tontine_app/core/common/entities/user.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/features/Auth/domain/repository/auth_repository.dart';

import '../../../../core/usecase/usecase.dart';
import 'package:fpdart/fpdart.dart';

class CurrentUser implements UseCase<UserEntity, NoParams> {
  final AuthRepository authRepository;
  CurrentUser(this.authRepository);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return await authRepository.currentUser();
  }
}
