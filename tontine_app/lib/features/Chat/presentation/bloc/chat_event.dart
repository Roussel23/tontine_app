part of 'chat_bloc.dart';



@immutable
sealed class ChatEvent {}

final class ChatUpload extends ChatEvent {
  final String posterId;
  final String messageText;

  ChatUpload({
    required this.posterId,
    required this.messageText,

  });
}

final class ChatFetchAllChats extends ChatEvent {}


final class ChatResponseUpload extends ChatEvent {
  final String posterId;
  final String response;

  ChatResponseUpload({
    required this.posterId,
    required this.response,

  });
}
