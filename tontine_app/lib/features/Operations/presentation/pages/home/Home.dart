import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/core/constants/constants.dart';
import 'package:tontine_app/core/helpers/helper_%20functions.dart';
import 'package:tontine_app/features/Auth/presentation/bloc/auth_bloc.dart';

import '../../../../../core/common/widgets/circular_progress_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static route() => MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      );

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
  }

  int pageIdx = 0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(listener: (context, state) {
      if (state is AuthFailure) {
        THelpersFunctions.showSnackBar(context, state.message);
      }
    }, builder: (context, state) {
      if (state is AuthSuccess) {
        return Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            onTap: (idx) {
              setState(() {
                pageIdx = idx;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: backgroundColor,
            selectedItemColor: Colors.deepOrangeAccent,
            unselectedItemColor: Colors.white,
            currentIndex: pageIdx,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home, size: 30),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.money_outlined, size: 25),
                label: 'Operations',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard, size: 25),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.message, size: 25),
                label: 'Chat',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings, size: 25),
                label: 'Settings',
              ),
            ],
          ),
          body: Container(
              alignment: Alignment.center,
              child: /* BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthFailure) {
                  THelpersFunctions.showSnackBar(context, state.message);
                }
              },
              builder: (context, state) {
                print("#######etat######");
                print(state);
                // if (state is AuthLoading) {
                //   return const CircularProgressIndicatorScreen();
                // }

               if (state is AuthSuccess) {
                 print("########RESULTAT########");
                 print(state.user.idUser);*/
                  pages[pageIdx] //;
              //}
              //   return const SizedBox();
              //       },
              ), // pages[pageIdx],
        ); /*);*/
      }
      return const SizedBox();
    });
  }
}
