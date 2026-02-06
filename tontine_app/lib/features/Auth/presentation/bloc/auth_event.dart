part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUp extends AuthEvent {
  final String username;
  final String email;
  final String password;
  final imageUrl;
  final String address;
  final String contact;
  final String status;

  AuthSignUp({
    required this.username,
    required this.email,
    required this.password,
    String? this.imageUrl,
    required this.address,
    required this.contact,
    required this.status,
  });
}

final class AuthUpdateUser extends AuthEvent {
  final  username;
  final  email;
  final password;
  final imageUrl;
  final  address;
  final contact;
  final  status;

  AuthUpdateUser({
    String? this.username,
    String? this.email,
    String? this.password,
    String? this.imageUrl,
    String? this.address,
    String? this.contact,
    String? this.status,
  });
}

final class AuthLogin extends AuthEvent {
  final String email;
  final String password;

  AuthLogin({
    required this.email,
    required this.password,
  });
}

final class AuthLogout extends AuthEvent{
}
final class AuthIsUserLoggedIn extends AuthEvent {}

final class AuthGetUserById extends AuthEvent{
  final String id;
  AuthGetUserById({required this.id});
}

final class AuthGetUser extends AuthEvent{}

