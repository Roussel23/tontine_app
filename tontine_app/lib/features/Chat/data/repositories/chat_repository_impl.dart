import 'package:tontine_app/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/features/Chat/domain/entities/Chat.dart';
import 'package:tontine_app/features/Chat/domain/repository/chat_repository.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/connection_checker.dart';
import '../datasources/chat_local_data_source.dart';
import '../datasources/chat_remote_data_source.dart';
import '../models/ChatModel.dart';

class ChatRepositoryImpl implements ChatRepository{

  final ChatRemoteDataSource chatRemoteDataSource ;
  final ChatLocalDataSource chatLocalDataSource;
  final ConnectionChecker connectionChecker;

  ChatRepositoryImpl(this.chatRemoteDataSource,
      this.chatLocalDataSource, this.connectionChecker);
  @override
  Future<Either<Failure, List<Chat>>> getAllChats() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final chats = chatLocalDataSource.loadChats();
        return right(chats);
      }
      final chats = await chatRemoteDataSource.getAllChats();
      chatLocalDataSource.uploadLocalChats(chat: chats);
      return right(chats);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, Chat>> uploadChat({required String posterId, required String messageText}) async{
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      ChatModel chatModel = ChatModel(

        posterId: posterId, idChat:  const Uuid().v1(),
        messageText: messageText, time: DateTime.now().toString(),
      );



      final uploadedChat= await chatRemoteDataSource.uploadChat(chatModel);
      return right(uploadedChat );
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  
}