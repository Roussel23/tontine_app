part of 'chat_bloc.dart';



@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatLoading extends ChatState {}

final class ChatFailure extends ChatState {
  final String error;
  ChatFailure(this.error);
}

final class ChatUploadSuccess extends ChatState {}

final class ChatsDisplaySuccess extends ChatState {
  final List<Chat> chat;
  ChatsDisplaySuccess(this.chat);
}



