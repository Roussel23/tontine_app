import 'package:tontine_app/features/Chat/domain/entities/Chat.dart';
import 'package:tontine_app/features/Chat/domain/entities/ChatResponse.dart';

class ChatModel extends Chat{
  ChatModel({required super.idChat, required super.messageText, required super.time,super.response, required super.posterId,
  super.posterAddress,super.posterContact,super.posterEmail,super.posterUsername});

  Map<String, dynamic> toMap() {
    return {
      "id": idChat,
      "messageText": messageText,
      "posterId":posterId,
      "response": response,
      "time": time,

    };
  }

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
        idChat: map['idchat'] as String??"",
        messageText: map['messageText'] as String ??"",
        posterId: map['posterId'] as String ??"",
        response: map['reponse'] as List<ChatResponse>,
        time: map['time']! as String??"",
        );

  }

  ChatModel copyWith({
    String? idChat,
    String? posterId,
    String? messageText,
    List<ChatResponse>? response,
    String? time,
    String? posterEmail,
    String? posterAddress,
    String? posterUsername,
    String? posterContact,
  }) {
    return ChatModel(
      idChat: idChat ?? this.idChat,
      posterId: posterId ?? this.posterId,
      messageText: messageText ?? this.messageText,
      response: response ?? this.response,
      time: time ?? this.time,
      posterEmail: posterEmail ?? this.posterEmail,
      posterUsername: posterUsername ?? this.posterUsername,
      posterAddress: posterAddress ?? this.posterAddress,
      posterContact: posterContact ?? this.posterContact,
    );
  }

}