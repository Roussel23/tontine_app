
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Chat/domain/usecases/upload_response.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/Chat.dart';
import '../../domain/usecases/get_all_chats.dart';
import '../../domain/usecases/upload_chat.dart';
part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final UploadChat _uploadChat;
  final UploadChatResponse _uploadChatResponse;
  final GetAllChats _getAllChats;
  ChatBloc({
    required UploadChat uploadChat,
    required UploadChatResponse uploadChatResponse,
    required GetAllChats getAllChats,
  })  : _uploadChat = uploadChat,
        _uploadChatResponse = uploadChatResponse,
        _getAllChats = getAllChats,
        super(ChatInitial()) {
    on<ChatEvent>((event, emit) => emit(ChatLoading()));
    on<ChatUpload>(_onChatUpload);
    on<ChatResponseUpload>(_onChatResponseUpload);
    on<ChatFetchAllChats>(_onFetchAllChats);
  }

  void _onChatUpload(
      ChatUpload event,
      Emitter<ChatState> emit,
      ) async {
    final res = await _uploadChat(
      UploadChatParams(
        posterId: event.posterId,
        messageText: event.messageText
      ),
    );

    res.fold(
          (l) => emit(ChatFailure(l.message)),
          (r) => emit(ChatUploadSuccess()),
    );
  }


  void _onChatResponseUpload(
      ChatResponseUpload event,
      Emitter<ChatState> emit,
      ) async {
    final res = await _uploadChatResponse(
      UploadResponseParams(
          posterId: event.posterId,
          response: event.response
      ),
    );

    res.fold(
          (l) => emit(ChatFailure(l.message)),
          (r) => emit(ChatUploadSuccess()),
    );
  }



  void _onFetchAllChats(
      ChatFetchAllChats event,
      Emitter<ChatState> emit,
      ) async {
    final res = await _getAllChats(NoParams());

    res.fold(
          (l) => emit(ChatFailure(l.message)),
          (r) => emit(ChatsDisplaySuccess(r)),
    );
  }
}
