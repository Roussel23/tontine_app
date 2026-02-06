import 'package:tontine_app/features/Operations/domain/entities/presence.dart';

class PresenceModel extends presence{
  PresenceModel({required super.idp, required super.amount, required super.iduser, required super.penalty,
    required super.time,  super.posterUsername,  super.posterEmail, super.posterAddress,super.posterContact});
  Map<String, dynamic> toMap() {
    return {
      "idp": idp,
      "amount": amount,
      "posteId": iduser,
      "penalty": penalty,
      "time": time,

    };
  }

  factory PresenceModel.fromMap(Map<String, dynamic> map) {
    return PresenceModel(
      idp: map['idp'] as String??"",
      amount: map['amount'] as double,
      iduser: map['iduser'] as String?? "",
      penalty: map['amount'] as double,
      time: map['time']! as String??"",
    );

  }

  PresenceModel copyWith({
    String? idp,
    String? iduser,
    double? amount,
    double? penalty,
    String? time,
    String? posterEmail,
    String? posterAddress,
    String? posterUsername,
    String? posterContact,
  }) {
    return PresenceModel(
      idp: idp ?? this.idp,
      iduser: iduser ?? this.iduser,
      amount: amount ?? this.amount,
      penalty: penalty ?? this.penalty,
      time: time ?? this.time,
      posterEmail: posterEmail ?? this.posterEmail,
      posterUsername: posterUsername ?? this.posterUsername,
      posterAddress: posterAddress ?? this.posterAddress,
      posterContact: posterContact ?? this.posterContact,
    );
  }

}