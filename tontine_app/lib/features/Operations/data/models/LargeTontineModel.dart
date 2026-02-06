import 'package:tontine_app/features/Operations/domain/entities/LargeTontine.dart';

class LargeTontineModel extends LargeTontine{
  LargeTontineModel({required super.idl, required super.amount, required super.iduser, required super.penalty, required super.time,
  super.posterAddress,super.posterContact,super.posterEmail,super.posterUsername});
  Map<String, dynamic> toMap() {
    return {
      "idl": idl,
      "amount": amount,
      "iduser": iduser,
      "penalty": penalty,
      "time": time,

    };
  }

  factory LargeTontineModel.fromMap(Map<String, dynamic> map) {
    return LargeTontineModel(
      idl: map['idl'] as String??"",
      amount: map['amount'] as double,
      iduser: map['iduser'] as String?? "",
      penalty: map['amount'] as double,
      time: map['time']! as String??"",
    );

  }

  LargeTontineModel copyWith({
    String? idl,
    String? iduser,
    double? amount,
    double? penalty,
    String? time,
    String? posterEmail,
    String? posterAddress,
    String? posterUsername,
    String? posterContact,
  }) {
    return LargeTontineModel(
      idl: idl ?? this.idl,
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