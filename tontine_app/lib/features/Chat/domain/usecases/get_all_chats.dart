import 'package:fpdart/src/either.dart';
import 'package:tontine_app/core/error/failure.dart';
import 'package:tontine_app/core/usecase/usecase.dart';
import 'package:tontine_app/features/Chat/domain/entities/Chat.dart';
import 'package:tontine_app/features/Chat/domain/repository/chat_repository.dart';

class GetAllChats implements UseCase<List<Chat>, NoParams> {
  final ChatRepository chatRepository;
  const GetAllChats(this.chatRepository);
  @override
  Future<Either<Failure, List<Chat>>> call(NoParams params) async{
    return await chatRepository.getAllChats();

  }
  
}