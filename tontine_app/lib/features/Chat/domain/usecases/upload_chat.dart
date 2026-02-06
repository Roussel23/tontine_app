import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Chat/domain/entities/Chat.dart';
import 'package:tontine_app/features/Chat/domain/repository/chat_repository.dart';

class UploadChat  implements UseCase<Chat,UploadChatParams>{

  final ChatRepository chatRepository;
  const UploadChat(this.chatRepository);

  @override
  Future<Either<Failure, Chat>> call(UploadChatParams params) async {

   return await chatRepository.uploadChat(posterId: params.posterId,
       messageText: params.messageText);

  }
  
  
}

class UploadChatParams {
  final String posterId;
  final String messageText;

  UploadChatParams({ required this.posterId,required this.messageText});
}