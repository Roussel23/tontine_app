import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/core/constants/constants.dart';
import 'package:tontine_app/core/utils/custom_button.dart';
import 'package:tontine_app/core/utils/text_input_field.dart';
import 'package:tontine_app/core/validators/validator.dart';
import 'package:tontine_app/features/Auth/presentation/pages/signup.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/HomeView.dart';

import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../Operations/presentation/pages/home/Home.dart';
import '../bloc/auth_bloc.dart';



class LoginScreen extends StatelessWidget {

  LoginScreen({super.key});

  static route() => MaterialPageRoute(
    builder: (context) => LoginScreen(),
  );

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    // super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
        alignment: Alignment.center,
        child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state)
    {
      if (state is AuthFailure) {
        THelpersFunctions.showSnackBar(context,state.message);
      }
      else if (state is AuthSuccess) {
        Navigator.pushAndRemoveUntil(
          context,
          HomeView.route(),
              (route) => false,
        );
      }
    },
    builder: (context, state) {
     /* if (state is AuthLoading) {
        return const CircularProgressIndicatorScreen();
      }*/


      return Form(
        key: formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Tontine Ma\'a Messia',
              style: TextStyle(
                fontSize: 35,
                color: titleColor,
                fontWeight: FontWeight.w900,
              ),
            ),
            const Text(
              'Login',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            Container(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: TextInputField(
                controller: _emailController,
                labelText: 'Email',
                icon: Icons.email,
                textInputType: TextInputType.emailAddress,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            Container(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: TextInputField(
                controller: _passwordController,
                labelText: 'Password',
                icon: Icons.lock,
                isObscure: true,
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            CustomButton(
                text: "Login",
                color: buttonColor,
                onTap: () {
                  var validatePasswordResult = TValidator.validatePassword(
                      _passwordController.text);
                  var validateEmailResult = TValidator.validateEmail(
                      _emailController.text);

                  if (validateEmailResult == null &&
                      validatePasswordResult == null) {

                    // context.read<AuthBloc>().add(
                    //   AuthLogin(email: _emailController.text.trim().toString(),
                    //     password: _passwordController.text.trim().toString(),
                    //   ),
                    // );
                    context.read<AuthBloc>().add(
                      AuthLogin(email: "frankroussel45@gmail.com",
                        password: "#12345",
                      ),
                    );
                    print("#####################################");
                    print(state);
                    print("#####################################");
                    _passwordController.clear();
                    _emailController.clear();

                  } else {
                    if (validateEmailResult != null) {
                      THelpersFunctions.showSnackBar(context,validateEmailResult);
                    } else {
                      if (validatePasswordResult != null) {
                        THelpersFunctions.showSnackBar(context,validatePasswordResult);
                      }
                    }
                  }
                }),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Don\'t have an account? ',
                  style: TextStyle(
                    fontSize: 15,
                  ),
                ),
                InkWell(
                  onTap: () =>
                  {
                  Navigator.push(context, SignupScreen.route())
                  },
                  child: const Text(
                    'Register',
                    style: TextStyle(
                        fontSize: 15, color: Colors.deepOrangeAccent),
                  ),
                ),
              ],
            ),
          ],
        ),
      );

    }
    ),
    ),
    );
    }
  }
