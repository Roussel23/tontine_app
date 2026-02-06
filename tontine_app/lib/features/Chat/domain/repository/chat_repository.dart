import 'package:tontine_app/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/features/Chat/domain/entities/Chat.dart';

abstract interface class ChatRepository{
  Future<Either<Failure, Chat>>uploadChat({
    required String posterId,
    required String messageText
});
  Future<Either<Failure, List<Chat>>> getAllChats();

}