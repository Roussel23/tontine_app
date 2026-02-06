import 'package:equatable/equatable.dart';

class UserEntity {
  final String idUser;
  final String username;
  final String email;
  final String? imageUrl;
  final String? password;
  final String address;
  final String contact;
  final String status;


  UserEntity({
    required this.idUser,
    required this.username,
    required this.email,
    this.imageUrl,
    this.password,
    required this.address,
    required this.contact,
    required this.status,
  });
}
