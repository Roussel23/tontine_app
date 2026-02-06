import '../../domain/entities/ChatResponse.dart';

class ResponseModel extends ChatResponse{
  ResponseModel({required super.idResponse, required super.response, required super.timeResponse,required super.posterId,
  super.posterAddress,super.posterContact,super.posterEmail,super.posterUsername});

  Map<String, dynamic> toMap() {
    return {
      "idResponse": idResponse,
      "response": response,
      "posterId": posterId,
      "timeResponse": timeResponse,

    };
  }

  factory ResponseModel.fromMap(Map<String, dynamic> map) {
    return ResponseModel(
      idResponse: map['idResponse'] as String??"",
      response: map['response'] as String ??"",
      posterId: map['posterId'] as String ??"",
      timeResponse: map['timeReponse']as String  ??"",
    );

  }

  ResponseModel copyWith({
    String? idResponse,
    String? posterId,
    String? response,
    String? timeResponse,
    String? posterEmail,
    String? posterAddress,
    String? posterUsername,
    String? posterContact,
  }) {
    return ResponseModel(
      idResponse: idResponse ?? this.idResponse,
      posterId: posterId ?? this.posterId,
      response: response ?? this.response,
      timeResponse: timeResponse ?? this.timeResponse,
      posterEmail: posterEmail ?? this.posterEmail,
      posterUsername: posterUsername ?? this.posterUsername,
      posterAddress: posterAddress ?? this.posterAddress,
      posterContact: posterContact ?? this.posterContact,
    );
  }

}