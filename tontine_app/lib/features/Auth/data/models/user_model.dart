

import '../../../../core/common/entities/user.dart';

class UserModel extends UserEntity {


  UserModel({
    required super.idUser,
    required super.username,
    required super.email,
    super.imageUrl,
    required super.address,
    required super.contact,
    required super.status,
  });



  Map<String, dynamic> toMap() {
    return {
      "iduser": idUser,
      "username": username,
      "email": email,
      "imageurl": imageUrl,
      "address": address,
      "contact": contact,
      "status": status
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
        idUser: map['iduser'] as String??"",
        username: map['username'] as String ??"",
        email: map['email'] as String ?? "",
        imageUrl: map['imageurl'] ?? "",
        address: map['address'] as String ?? "",
        contact: map['contact'] as String ?? "",
        status: map['status'] as String ?? "");

  }

  UserModel copyWith({
    String? idUser,
    String? username,
    String? email,
    String? imageUrl,
    String? address,
    String? contact,
  }){
    return UserModel(idUser: this.idUser, username: this.username, email: this.email, address: this.address, contact: this.contact,status: this.status);
  }
}