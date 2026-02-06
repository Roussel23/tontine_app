import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/features/Chat/domain/entities/ChatResponse.dart';

abstract interface class ChatResponseRepository{
  Future<Either<Failure, ChatResponse>>uploadChatResponse({
    required String posterId,
    required String response
  });
}