import 'package:hive/hive.dart';
import 'package:tontine_app/features/Chat/data/models/ResponseModel.dart';

import '../../domain/entities/Chat.dart';
import '../models/ChatModel.dart';

abstract interface class ChatLocalDataSource{

  void uploadLocalChats({required List<ChatModel> chat});
  void uploadLocalChatResponse({required List<ResponseModel> chatResponse});
  List<Chat> loadChats();

}

class ChatLocalDataSourceImpl implements ChatLocalDataSource{
  final Box box;
  ChatLocalDataSourceImpl(this.box);
  @override
  List<Chat> loadChats() {
    List<ChatModel> chats = [];
    box.read(() {
      for (int i = 0; i < box.length; i++) {
        chats.add(ChatModel.fromMap(box.get(i.toString())));
      }
    });

    return chats;
  }

  @override
  void uploadLocalChats({required List<ChatModel> chat}) {
    box.clear();

        box.write(() {
          for (int i = 0; i < chat.length; i++) {
            box.put(i.toString(), chat[i].toMap());
          }
        });
  }

  @override
  void uploadLocalChatResponse({required List<ResponseModel> chatResponse}) {
    box.clear();

    box.write(() {
      for (int i = 0; i < chatResponse.length; i++) {
        box.put(i.toString(), chatResponse[i].toMap());
      }
    });
  }

}