
import 'package:fpdart/fpdart.dart';
import 'package:tontine_app/core/error/failure.dart';

import 'package:tontine_app/features/Chat/domain/entities/ChatResponse.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/connection_checker.dart';
import '../../domain/repository/response_repository.dart';
import '../datasources/chat_local_data_source.dart';
import '../datasources/chat_remote_data_source.dart';
import '../models/ResponseModel.dart';

class ChatResponseRepositoryImpl implements ChatResponseRepository{
  final ChatRemoteDataSource chatRemoteDataSource ;
  final ChatLocalDataSource chatLocalDataSource;
  final ConnectionChecker connectionChecker;

  ChatResponseRepositoryImpl(this.chatRemoteDataSource,
      this.chatLocalDataSource, this.connectionChecker);

  @override
  Future<Either<Failure, ChatResponse>> uploadChatResponse({required String posterId, required String response}) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure(Constants.noConnectionErrorMessage));
      }
      ResponseModel responseModel = ResponseModel(

        posterId: posterId, idResponse:  const Uuid().v1(),
        response: response, timeResponse: DateTime.now().toString(),
      );



      final uploadedChatResponse= await chatRemoteDataSource.uploadChatResponse(responseModel);
      return right(uploadedChatResponse );
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }



}