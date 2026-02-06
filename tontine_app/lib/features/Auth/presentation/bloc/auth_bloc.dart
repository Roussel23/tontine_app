import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/core/common/entities/user.dart';
import 'package:tontine_app/features/Auth/domain/usecases/get_user.dart';
import 'package:tontine_app/features/Auth/domain/usecases/update_user.dart';
import 'package:tontine_app/features/Auth/domain/usecases/user_logout.dart';

import '../../../../core/common/cubits/app_user/app_user_cubit.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/current_user.dart';
import '../../domain/usecases/get_user_by_id.dart';
import '../../domain/usecases/user_login.dart';
import '../../domain/usecases/user_sign_up.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UpdateUser _updateUser;
  final GetUserById _getUserById;
  final UserLogin _userLogin;
  final UserLogout _userLogout;
  final GetUser _getUser;
  final CurrentUser _currentUser;
  final AppUserCubit _appUserCubit;
  AuthBloc({
    required UserSignUp userSignUp,
    required UpdateUser updateUser,
    required GetUserById getUserById,
    required UserLogin userLogin,
    required UserLogout logout,
    required GetUser getUser,
    required CurrentUser currentUser,
    required AppUserCubit appUserCubit,
  })  : _userSignUp = userSignUp,
        _updateUser=updateUser,
        _getUserById=getUserById,
        _userLogin = userLogin,
        _getUser=getUser,
        _userLogout = logout,
        _currentUser = currentUser,
        _appUserCubit = appUserCubit,
        super(AuthInitial()) {
    on<AuthEvent>((_, emit) => emit(AuthLoading()));
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthGetUserById>(_onAuthGetUserById);
    on<AuthUpdateUser>(_onAuthUpdateUser);
    on<AuthLogin>(_onAuthLogin);
    on<AuthLogout>(_onAuthLogout);
    on<AuthIsUserLoggedIn>(_isUserLoggedIn);
    on<AuthGetUser>(_onAuthGetUser);
  }

  void _isUserLoggedIn(
      AuthIsUserLoggedIn event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _currentUser(NoParams());

    res.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) => _emitAuthSuccess(r, emit),
    );
  }

  void _onAuthSignUp(
      AuthSignUp event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _userSignUp(
      UserSignUpParams(

          username: event.username,
          email: event.email,
          password: event.password,
          imageUrl: event.imageUrl,
          address: event.address,
          contact: event.contact,
          status: event.status
      ),
    );

    res.fold(
          (failure) => emit(AuthFailure(failure.message)),
          (user) => _emitAuthSuccess(user, emit),
    );
  }


  void _onAuthGetUser(
      AuthGetUser event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _getUser(NoParams()
    );

    res.fold(
          (failure) => emit(AuthFailure(failure.message)),
          (user) => _emitAuthSuccess(user, emit),
    );
  }





  void _onAuthUpdateUser(
      AuthUpdateUser event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _updateUser(
      UpdateUserParams(

          username: event.username,
          email: event.email,
          password: event.password,
          imageUrl: event.imageUrl,
          address: event.address,
          contact: event.contact,
          status: event.status
      ),
    );

    res.fold(
          (failure) => emit(AuthFailure(failure.message)),
          (user) => _emitAuthSuccess(user, emit),
    );
  }

  void _onAuthLogin(
      AuthLogin event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _userLogin(
      UserLoginParams(
        email: event.email,
        password: event.password,
      ),
    );

    res.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) => _emitAuthSuccess(r, emit),
    );
  }


  void _onAuthGetUserById(
      AuthGetUserById event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _getUserById(
      GetUserByIdParams(id: event.id

      ),
    );

    res.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) => _emitAuthSuccess(r, emit),
    );
  }

  void _onAuthLogout(
      AuthLogout event,
      Emitter<AuthState> emit,
      ) async {
    final res = await _userLogout(
      NoParams()
    );

    res.fold(
          (l) => emit(AuthFailure(l.message)),
          (r) => emit(LogoutSuccess()),
    );
  }

  void _emitAuthSuccess(
      UserEntity user,
      Emitter<AuthState> emit,
      ) {
    _appUserCubit.updateUser(user);
    emit(AuthSuccess(user));
  }
}

