
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:tontine_app/core/theme/theme.dart';
import 'package:tontine_app/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:tontine_app/features/Auth/presentation/pages/login.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/Home.dart';

import 'features/Chat/presentation/bloc/chat_bloc.dart';
import 'features/Operations/presentation/bloc/operation_bloc.dart';
import 'init_dependencies.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => serviceLocator<AppUserCubit>(),
      ),
      BlocProvider(
        create: (_) => serviceLocator<AuthBloc>(),
      ),
      BlocProvider(
        create: (_) => serviceLocator<ChatBloc>(),
      ),
      BlocProvider(
        create: (_) => serviceLocator<OperationBloc>(),
      ),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthIsUserLoggedIn());
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tontine Ma\'a Messia',
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: BlocSelector<AppUserCubit, AppUserState, bool>(
        selector: (state) {
          return state is AppUserLoggedIn;
        },
        builder: (context, isLoggedIn) {
          if (isLoggedIn) {
            return const HomeScreen();
          }
          return LoginScreen();
        },
      ),
    );
  }
}
