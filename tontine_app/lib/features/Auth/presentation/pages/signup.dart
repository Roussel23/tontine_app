import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/core/common/widgets/circular_progress_indicator.dart';
import 'package:tontine_app/core/helpers/helper_%20functions.dart';
import 'package:tontine_app/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:tontine_app/features/Auth/presentation/pages/signup2.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/HomeView.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/text_input_field.dart';
import '../../../../core/validators/validator.dart';
import '../../data/datasources/database/database_user.dart';


class SignupScreen extends StatelessWidget {
  SignupScreen({Key? key}) : super(key: key);

  static route() => MaterialPageRoute(
    builder: (context) => SignupScreen(),
  );


  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  // bool loading = false;
  //
   //AuthRepository auth = AuthRepository();
  //
  UserDataBase db = UserDataBase.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 90.0),
            child: Container(
              alignment: Alignment.center,
              child: BlocConsumer<AuthBloc,AuthState>(
                listener: (context, state) {
                  /*if (state is AuthFailure) {
                    THelpersFunctions.showSnackBar(context,state.message);
                  } else */if (state is AuthSuccess) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      HomeView.route(),
                          (route) => false,
                    );
                  }
                },
                builder: (context, state) {
                  // if (state is AuthLoading) {
                  // return const CircularProgressIndicatorScreen();
                  // }
                  return Column(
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
                      'Register',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(
                      height: 35,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        ' Please, enter your username, email and password for your Gmail Account',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextInputField(
                        controller: _usernameController,
                        labelText: 'Username',
                        icon: Icons.person,
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextInputField(
                        controller: _emailController,
                        labelText: 'Email',
                        icon: Icons.email,
                        textInputType: TextInputType.emailAddress
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextInputField(
                        controller: _passwordController,
                        labelText: 'Password',
                        isObscure: true,
                        icon: Icons.lock,
                      ),
                    ),
                
                    const SizedBox(
                      height: 40,
                    ),
                    CustomButton(
                      text: "Continue",
                      color: buttonLightColor,
                      onTap: () async{
                        String? validateUsernameResult = TValidator.validateUsername(_usernameController.text);
                        String? validateEmailResult = TValidator.validateEmail(_emailController.text);
                        String? validatePasswordResult = TValidator.validatePassword(_passwordController.text);
                
                        if(validateEmailResult == null && validatePasswordResult == null){

                          await db.saveItemInLocalStorage("username", _usernameController.text);
                          await db.saveItemInLocalStorage("email", _emailController.text);
                          await db.saveItemInLocalStorage("password", _passwordController.text);
                         // await auth.registerWithEmailAndPassword(_emailController.text, _passwordController.text);
                          _emailController.clear();
                          _usernameController.clear();
                          _passwordController.clear();

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => Signup2Screen(),
                            ),
                          );
                
                        } else {
                                if (validateEmailResult != null) {
                                THelpersFunctions.showSnackBar(context,validateEmailResult);
                                } else {
                                if (validatePasswordResult != null) {
                                THelpersFunctions.showSnackBar(context,validatePasswordResult);
                                }else {
                                    if (validateUsernameResult != null) {
                                    THelpersFunctions.showSnackBar(context,validateUsernameResult);
                                    }
                                }}}
                
                      }
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                  ],
                );},
              ),
            ),
          ),
        ),
      ),
    );
  }
}
