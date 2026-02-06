import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tontine_app/features/Settings/presentation/pages/user_profile.dart';

import '../../../../core/common/widgets/circular_progress_indicator.dart';
import '../../../../core/helpers/helper_ functions.dart';
import '../../../../core/validators/validator.dart';
import '../../../Auth/presentation/bloc/auth_bloc.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});
  static route() => MaterialPageRoute(
    builder: (context) => const ChangePasswordPage(),
  );

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthGetUser());
  }

  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      var validateNewPasswordResult = TValidator.validatePassword(
          _newPasswordController.text);
      var validateOldPasswordResult = TValidator.validatePassword(
          _oldPasswordController.text);
      var validateConfirmPasswordResult = TValidator.validatePassword(
          _confirmPasswordController.text);


      if (validateNewPasswordResult == null &&
          validateOldPasswordResult == null &&
          validateConfirmPasswordResult == null && _newPasswordController.text.trim() == _confirmPasswordController.text.trim()) {
        context.read<AuthBloc>().add(
            AuthUpdateUser(
                password: _newPasswordController.text.trim()
            )
        );
        _oldPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
      } else {
        if (validateConfirmPasswordResult != null) {
          THelpersFunctions.showSnackBar(
              context, validateConfirmPasswordResult);
        } else {
          if (validateOldPasswordResult != null) {
            THelpersFunctions.showSnackBar(context, validateOldPasswordResult);
          } else {
            if (validateNewPasswordResult != null) {
              THelpersFunctions.showSnackBar(
                  context, validateNewPasswordResult);
            }else if( _newPasswordController.text.trim() == _confirmPasswordController.text.trim() ){
              THelpersFunctions.showSnackBar(
                  context, "New password and Confirm password are different ");
            }

          }
          }
        }
      }
    }


  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change password"),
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
          if(state.user.password == _oldPasswordController.text.trim()){
            THelpersFunctions.showSnackBar(context,"Profile updated successfully");
            Navigator.push(context, user_profile.route());

          }
          THelpersFunctions.showSnackBar(context,"Password is not correct");

        }
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Ancien mot de passe
                TextFormField(
                  controller: _oldPasswordController,
                  obscureText: _obscureOld,
                  decoration: InputDecoration(
                    labelText: "Old Password",
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureOld ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => _obscureOld = !_obscureOld),
                    ),
                      floatingLabelStyle: TextStyle(color: Colors.white),
                  ),
                  validator: (value) =>
                  value == null || value.isEmpty ? "Field is required" : null,
                ),
                const SizedBox(height: 20),

                // Nouveau mot de passe
                TextFormField(
                  controller: _newPasswordController,
                  obscureText: _obscureNew,
                  decoration: InputDecoration(
                    labelText: "New password",
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureNew ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => _obscureNew = !_obscureNew),
                    ),
                      floatingLabelStyle: TextStyle(color: Colors.white)
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Field is required";
                    } else if (value.length < 6) {
                      return "Least more than 6 characters";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Confirmation du mot de passe
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirm,
                  decoration: InputDecoration(
                    labelText: "Confirm password",
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock_reset),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirm ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => _obscureConfirm = !_obscureConfirm),
                    ),
                    floatingLabelStyle: TextStyle(color: Colors.white),
                  ),
                  validator: (value) {
                    if (value != _newPasswordController.text) {
                      return "New password and Confirm password are different ";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // Bouton Valider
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
