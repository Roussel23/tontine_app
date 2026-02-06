
import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Chat/domain/entities/ChatResponse.dart';
import 'package:tontine_app/features/Chat/domain/repository/response_repository.dart';

class UploadChatResponse  implements UseCase<ChatResponse,UploadResponseParams>{
  final ChatResponseRepository chatResponseRepository;
  const UploadChatResponse(this.chatResponseRepository);

  @override
  Future<Either<Failure, ChatResponse>> call(UploadResponseParams params) async {
    return await chatResponseRepository.uploadChatResponse(
        posterId: params.posterId,
        response: params.response);
  }


}

class UploadResponseParams{
  final String posterId;
  final String response;

  UploadResponseParams({ required this.posterId, required this.response});
}