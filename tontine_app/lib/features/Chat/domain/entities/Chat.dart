import 'package:tontine_app/features/Chat/domain/entities/ChatResponse.dart';

class Chat{
  String idChat;
  String posterId;
  String messageText;
  List<ChatResponse>? response;
  String time;
  final String? posterUsername;
  final String? posterEmail;
  final String? posterAddress;
  final String? posterContact;



  Chat(
      {required this.idChat,
        required this.messageText,
        required this.posterId,
        required this.time,
      response,this.posterUsername, this.posterEmail, this.posterAddress, this.posterContact, });
}