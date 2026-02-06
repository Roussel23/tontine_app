
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/features/Auth/domain/repository/auth_repository.dart';

import '../../../../core/usecase/usecase.dart';
import 'package:fpdart/fpdart.dart';

class UserLogout implements UseCase<void, NoParams> {
  final AuthRepository authRepository;
  UserLogout(this.authRepository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await authRepository.logout();
  }
}
