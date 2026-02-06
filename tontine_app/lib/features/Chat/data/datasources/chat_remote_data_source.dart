import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tontine_app/features/Chat/data/models/ChatModel.dart';

import '../../../../core/error/exceptions.dart';
import '../models/ResponseModel.dart';

abstract interface class ChatRemoteDataSource{

  Future<ChatModel> uploadChat(ChatModel presenceModel);
  Future<ResponseModel> uploadChatResponse(ResponseModel chatResponse);
  Future<List<ChatModel>> getAllChats();


}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource{
  final SupabaseClient supabaseClient;
  ChatRemoteDataSourceImpl(this.supabaseClient);
  @override
  Future<List<ChatModel>> getAllChats() async{
    try {
      final Chats =
          await supabaseClient.from('tontine_app').select('*, profile(username,email,address,contact)');
      return Chats
          .map(
            (Chat) => ChatModel.fromMap(Chat).copyWith(
          posterUsername: Chat['profile']['username'],
          posterEmail: Chat['profile']['email'],
          posterAddress: Chat['profile']['address'],
          posterContact: Chat['profile']['contact'],
        ),
      )
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ChatModel> uploadChat(ChatModel chatModel) async{
    try {
      final ChatData =
      await supabaseClient.from('chat').insert(chatModel.toMap()).select();

      return ChatModel.fromMap(ChatData.first);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ResponseModel> uploadChatResponse(ResponseModel chatResponseModel) async {
    try {
      final ChatResponseData =
      await supabaseClient.from('chatresponse').insert(chatResponseModel.toMap()).select();

      return ResponseModel.fromMap(ChatResponseData.first);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  
}
