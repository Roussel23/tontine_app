import 'package:tontine_app/features/Operations/domain/entities/tontine.dart';

class TontineModel extends tontine{
  TontineModel({required super.idt, required super.amount, required super.iduser, required super.penalty, required super.time,
  super.posterAddress,super.posterContact,super.posterEmail,super.posterUsername});
  Map<String, dynamic> toMap() {
    return {
      "idt": idt,
      "amount": amount,
      "iduser": iduser,
      "penalty": penalty,
      "time": time,

    };
  }

  factory TontineModel.fromMap(Map<String, dynamic> map) {
    return TontineModel(
      idt: map['idt'] as String??"",
      amount: map['amount'] as double,
      iduser: map['iduser'] as String?? "",
      penalty: map['amount'] as double,
      time: map['time']! as String??"",
    );

  }

  TontineModel copyWith({
    String? idt,
    String? iduser,
    double? amount,
    double? penalty,
    String? time,
    String? posterEmail,
    String? posterAddress,
    String? posterUsername,
    String? posterContact,
  }) {
    return TontineModel(
      idt: idt ?? this.idt,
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