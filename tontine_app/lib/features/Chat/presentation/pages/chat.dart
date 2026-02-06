import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:tontine_app/features/Chat/domain/entities/ChatMessage.dart';
import 'package:tontine_app/features/Chat/domain/usecases/upload_chat.dart';
import 'package:tontine_app/features/Settings/presentation/pages/settings.dart';
import 'package:tontine_app/features/Settings/presentation/pages/user_profile.dart';

import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../../core/validators/validator.dart';
import '../../../Auth/presentation/pages/login.dart';
import '../bloc/chat_bloc.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  static route() =>
      MaterialPageRoute(
        builder: (context) => const ChatScreen(),
      );

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthGetUser());
    context.read<ChatBloc>().add(ChatFetchAllChats());
  }

  late final String userId;
  final formKey = GlobalKey<FormState>();
  final messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.indigo,
        flexibleSpace: SafeArea(
            child: Container(
              padding: const EdgeInsets.only(
                right: 16,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, user_profile.route());
                    },
                    child: const CircleAvatar(
                      backgroundImage: AssetImage('assets/user1.jpeg'),
                      maxRadius: 20,
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Ma'a Messia",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(
                          height: 6,
                        ),
                        Text(
                          "Anyone can send messages",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        )
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(context, SettingsScreen.route());
                    },
                    icon: const Icon(
                      Icons.settings,
                      color: Colors.black54,
                    ),
                  )
                ],
              ),
            )),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            THelpersFunctions.showSnackBar(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const CircularProgressIndicatorScreen();
          }
          if (state is LogoutSuccess) {
            Navigator.push(context, LoginScreen.route());
          }

          if (state is AuthSuccess) {
            userId = state.user.idUser;
            return content();
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget content() {
    return BlocConsumer<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state is ChatFailure) {
          THelpersFunctions.showSnackBar(context, state.error);
        }
      },
      builder: (context, state) {
        if (state is ChatLoading) {
          return const CircularProgressIndicatorScreen();
        }

        if (state is ChatUploadSuccess) {
          Navigator.push(context, ChatScreen.route());
        }
        if (state is ChatsDisplaySuccess) {
          return Stack(
            children: [
              //chat bubble view
              ListView.builder(
                  itemCount: state.chat.length,
                  itemBuilder: ((context, index) {
                    return Container(
                      padding: const EdgeInsets.only(
                          left: 14, right: 14, top: 10, bottom: 10),
                      child: Align(
                        alignment: state.chat[index].posterId == userId
                            ? Alignment.topLeft
                            : Alignment.topRight,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: state.chat[index].posterId == userId
                                  ? Colors.grey
                                  : Colors.brown),
                          padding: const EdgeInsets.all(5),
                          child: Column(
                            children: [
                              Text(state.chat[index].posterUsername.toString(),
                                style: const TextStyle(
                                  color: Colors.greenAccent, fontSize: 15,
                                ),),
                              const SizedBox(height: 10,),
                              Text(
                                state.chat[index].messageText.toString()
                                ,
                                style: const TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  })),
              Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.only(left: 10, bottom: 10, top: 10),
                  height: 60,
                  width: double.infinity,
                  color: Colors.teal,
                  child: Row(
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: Colors.lightBlue,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Expanded(
                        child: Form(
                          key: formKey,
                          child: TextFormField(
                            controller: messageController,
                            validator: (value) =>
                            value == null || value.isEmpty
                                ? "Field is required"
                                : null,
                            decoration: const InputDecoration(
                              hintText: "Write message...",
                              hintStyle: TextStyle(color: Colors.black54),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 8, // haut et bas
                                horizontal: 16, // gauche et droite
                              ),
                            ),
                            style: const TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      FloatingActionButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<ChatBloc>().add(
                                ChatUpload(posterId: userId, messageText:messageController.text.trim())
                            );
                          }
                        },
                        backgroundColor: Colors.blue,
                        elevation: 0,
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 18,
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          );
        }
        return const SizedBox();
      },
    );
  }
}
