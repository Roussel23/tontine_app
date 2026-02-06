
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tontine_app/features/Settings/presentation/pages/user_profile.dart';

import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../../core/validators/validator.dart';
import '../../../Auth/presentation/bloc/auth_bloc.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});
  static route() => MaterialPageRoute(
    builder: (context) => const EditProfile(),
  );

  @override
  State<EditProfile> createState() => _EditProfileState();

}

class _EditProfileState extends State<EditProfile> {

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthGetUser());
  }
  final _formKey = GlobalKey<FormState>();


  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();


  File? _image;

  Future<void> _pickImage() async {
    final pickedFile =
    await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _image = File(pickedFile.path));
    }
  }

  void _submit() {
    // if (_formKey.currentState!.validate()) {
    //   // TODO: Enregistrer les modifications (API ou base de données)
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(content: Text("Profil mis à jour avec succès")),
    //   );



      var validateNameResult = TValidator.validateUsername(
          _nameController.text);
      var validateAddressResult = TValidator.validateAddress(
          _addressController.text);
      var validatePhoneResult = TValidator.validatePhoneNumber(
          _phoneController.text);
      var validateEmailResult = TValidator.validateEmail(
          _emailController.text);

      if (validateEmailResult == null &&
          validateNameResult == null&& validatePhoneResult == null && validateAddressResult == null) {

        context.read<AuthBloc>().add(
          AuthUpdateUser(
            username: _nameController.text.trim(),email: _emailController.text.trim(),
            address: _addressController.text.trim(),contact: _phoneController.text.trim(),
            imageUrl: _image?.path!
          )
        );
        _nameController.clear();
        _emailController.clear();
        _addressController.clear();
        _phoneController.clear();
        _image = null;

  

      } else {
        if (validateEmailResult != null) {
          THelpersFunctions.showSnackBar(context,validateEmailResult);
        } else {
          if (validateNameResult != null) {
            THelpersFunctions.showSnackBar(context,validateNameResult);
          }else {
            if (validateAddressResult != null) {
              THelpersFunctions.showSnackBar(context,validateAddressResult);
            }else {
              if (validatePhoneResult != null) {
                THelpersFunctions.showSnackBar(context,validatePhoneResult);
              }
            }
          }
        }
      }
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modify profile"),
        backgroundColor: Colors.indigo,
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

          if (state is AuthSuccess) {
            THelpersFunctions.showSnackBar(context,"Profile updated successfully");
            Navigator.push(context, user_profile.route());
          }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // 🖼️ Avatar
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: _image != null
                        ? FileImage(_image! as File)
                        : const NetworkImage(
                      "https://randomuser.me/api/portraits/women/1.jpg",
                    ) as ImageProvider,
                    child: const Align(
                      alignment: Alignment.bottomRight,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 15,
                        child: Icon(Icons.edit, size: 16, color: Colors.indigo),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 📝 Nom
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Full username",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                    floatingLabelStyle: TextStyle(color: Colors.white)
                  ),

                  validator: (value) =>
                  value == null || value.isEmpty ? "Username required" : null,
                ),
                const SizedBox(height: 16),

                // 📧 Email
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                      floatingLabelStyle: TextStyle(color: Colors.white)
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Email required";
                    if (!value.contains('@')) return "Valid Email";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 📱 Téléphone
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                      floatingLabelStyle: TextStyle(color: Colors.white)
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Phone required" : null,
                ),
                const SizedBox(height: 16),

                // 📍 Adresse
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: "Address",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_on),
                      floatingLabelStyle: TextStyle(color: Colors.white)
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Address required" : null,
                ),
                const SizedBox(height: 24),

                // 🔘 Bouton enregistrer
                ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save),
                  label: const Text("Save"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                )
              ],
            ),
          ),
        );},
      ),

    );
  }

}
