import 'dart:io';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tontine_app/core/common/widgets/circular_progress_indicator.dart';
import 'package:tontine_app/core/utils/pick_image.dart';
import 'package:tontine_app/core/validators/validator.dart';
import 'package:tontine_app/features/Auth/data/datasources/database/database_user.dart';
import 'package:tontine_app/features/Auth/presentation/bloc/auth_bloc.dart';
import 'package:tontine_app/features/Operations/presentation/pages/home/HomeView.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/text_input_field.dart';

class Signup2Screen extends StatefulWidget {
  Signup2Screen({super.key});

  static route() => MaterialPageRoute(
    builder: (context) => Signup2Screen(),
  );

  @override
  State<Signup2Screen> createState() => _Signup2ScreenState();
}

class _Signup2ScreenState extends State<Signup2Screen> {
  Future<File?> convertXFileToFile(Future<XFile>? futureXFile) async {
    XFile? xfile = await futureXFile;

    if (xfile != null) {
      return File(xfile.path);
    }

    return null;
  }

  final TextEditingController _contactController = TextEditingController();

  //Future<XFile?> pickedImage=null;
  final TextEditingController _addressController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  File? _imageFile;

  // bool loading = false;
  UserDataBase db = UserDataBase.instance;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 50.0),
            child: Container(
              alignment: Alignment.center,
              child: BlocConsumer<AuthBloc,AuthState>(
                listener: (context, state) {
                  if (state is AuthFailure) {
                    THelpersFunctions.showSnackBar(context,state.message);
                  } else if (state is AuthSuccess) {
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
                      height: 25,
                    ),
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 120.0),
                          child: CircleAvatar(
                              radius: 64,
                              backgroundColor: Colors.grey.shade300,
                              // : Image.asset('lib/assets/images/image1.jpg');
                            backgroundImage: _imageFile != null ? FileImage(_imageFile!) : null,
                            child: _imageFile == null
                                ? const Icon(Icons.person, size: 60, color: Colors.white70)
                                : null,
                          ),

                       ),
                        Positioned(
                          bottom: -10,
                          left: 185,
                          child: IconButton(
                            onPressed: () async {
                              final file = await pickImage();
                              setState(() {
                                _imageFile = file;
                              });
                            },
                            icon: const Icon(
                              Icons.add_a_photo,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const Divider(
                      height: 1.0,
                      thickness: 2,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Container(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextInputField(
                        controller: _contactController,
                        labelText: 'Contact',
                        icon: Icons.person,
                        textInputType: TextInputType.phone,
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextInputField(
                        controller: _addressController,
                        labelText: 'Address',
                        icon: Icons.location_city,
                      ),
                    ),

                    const SizedBox(
                      height: 40,
                    ),
                    CustomButton(
                        text: "SignUp",
                        color: buttonLightColor,
                        onTap: () async {

                          String? validateContactResult = TValidator.validatePhoneNumber(_contactController.text);
                          String? validateAddressResult = TValidator.validateAddress(_addressController.text);

                          if(validateContactResult == null && validateAddressResult == null){

                            final _imageFile = this._imageFile;
                            if (_imageFile != null) {
                              // ✅ Chemin local de l'image
                              final String imagePath = (_imageFile.path);
                              // context.read<AuthBloc>().add(
                              //     AuthSignUp(username: db.getItem("username").toString(), email: db.getItem("email").toString(), password: db.getItem("password").toString(),
                              //       address: _addressController.text.trim().toString(), contact: _contactController.text.trim().toString(),imageUrl: imagePath,status: "member")
                              // );

                              context.read<AuthBloc>().add(
                                  AuthSignUp(username: "user12345", email: "frankroussel45@gmail.com", password: "#12345",
                                      address: "douala", contact: "687543543",status: "member")
                              );

                            } else {

                              //context.read<AuthBloc>().add(
                              //     AuthSignUp(username: db.getItem("username").toString(), email: db.getItem("email").toString() /*"frankroussel45@gmail.com"*/, password: db.getItem("password").toString(),
                              //       address: _addressController.text.trim().toString(), contact: _contactController.text.trim().toString(),status: "member")
                              // );

                              context.read<AuthBloc>().add(
                                  AuthSignUp(username: "user12345", email: "frankroussel45@gmail.com", password: "#12345",
                                      address: "douala", contact: "687543543",status: "member")
                              );
                              _addressController.clear();
                              _contactController.clear();

                            }


                          }else {
                            if (validateAddressResult != null) {
                              THelpersFunctions.showSnackBar(context,validateAddressResult);
                            } else {
                              if (validateContactResult != null) {
                                THelpersFunctions.showSnackBar(context,validateContactResult);
                              }
                            }}
                        }
                    ),
                  ],
                );}
              ),
            ),
          ),
        ),
      ),
    );
  }
}

