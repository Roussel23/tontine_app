import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Chat/presentation/pages/chat.dart';
import 'package:tontine_app/features/Operations/presentation/pages/dashboard/ReceiverPage.dart';
import 'package:tontine_app/features/Operations/presentation/pages/dashboard/TontineMembersPage.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/Home.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/PenaltyPage.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/TontineFormPage.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/TontineView.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/cotisationPage.dart';
import 'package:tontine_app/features/Operations/presentation/pages/operations/operation.dart';
import 'package:tontine_app/features/Settings/presentation/pages/settings.dart';

import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../Auth/presentation/bloc/auth_bloc.dart';

class BlogCard extends StatefulWidget {
  final String title;
  final IconData imageUrl;
  final Color color;
  final String route;

  const BlogCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.color,
    required this.route,
  });

  @override
  State<BlogCard> createState() => _BlogCardState();
}

class _BlogCardState extends State<BlogCard> {
 @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(listener: (context, state) {
      if (state is AuthFailure) {
        THelpersFunctions.showSnackBar(context, state.message);
      }
    }, builder: (context, state) {
      // if (state is AuthLoading) {
      //   return const CircularProgressIndicatorScreen();
      // }
      print("####BLOgCard###");
      print(state);
      if (state is AuthSuccess) {
        print(state.user.email);
        return GestureDetector(
          onTap: () {
            switch (widget.route) {
              case "/largetontine":
                Navigator.push(
                    context,
                    CotisationPage.route(
                        rubric: "largetontine", iduser: state.user.idUser));
              case "/tontine":
                Navigator.push(
                    context, CotisationPage.route(rubric: "tontine",iduser: state.user.idUser));
              case "/presence":
                Navigator.push(
                    context,
                    CotisationPage.route(
                      rubric: "presence",iduser: state.user.idUser
                    ));
              case "/members":
                Navigator.push(context, CotisationAdminPage.route());
              case "/chat":
                Navigator.push(context, ChatScreen.route());
              case "/settings":
                Navigator.push(context, SettingsScreen.route());
              case "/receiverPage":
                Navigator.push(context, ReceiverPage.route());
              case "/tontineView":
                Navigator.push(context, TontineView.route());
              case "/operations":
                Navigator.push(context, OperationScreen.route());
              case "/tontineFormPage":
                Navigator.push(context, TontineFormPage.route(rubric:"" ,id: state.user.idUser));
              case "/penaltyPage":
                Navigator.push(context, PenaltyPage.route());
              default:
                Navigator.push(context, HomeScreen.route());
            }
          },
          child: Column(
            children: [
              Container(
                height: 100,
                width: 100,
                margin: const EdgeInsets.fromLTRB(10, 10, 10, 10).copyWith(
                  bottom: 4,
                ),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  widget.imageUrl,
                  size: 40,
                ),
              ),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }
      return const SizedBox();
    });
  }
}
