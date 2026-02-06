
import 'dart:ffi';

class TValidator{
  static String ? validateEmail( String? value) {
    if(value ==null || value.isEmpty) {
      return 'Email is required';
    }

    //Regular expression for validation
    final emailRegExp =RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if(!emailRegExp.hasMatch(value)){
      return 'Invalid email address';
    }
    return null;
  }

  static String ? validatePassword( String? value) {
    if(value ==null || value.isEmpty) {
      return 'Password is required';
    }



    //Check for minimum password length
    if(value.length < 6){
      return 'Password must be at least 6 characters long';
    }
    // Check for special characters
    if(!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))){
      return 'Password must contain at least one special character';
    }
    return null;
  }

  static String ? validatePhoneNumber( String? value) {
    if(value ==null || value.isEmpty) {
      return 'Phone number is required';
    }

    //Regular expression for phone number validation (assuming a 10 digits US phone number format)
    final phoneRegExp =RegExp(r'^^\d{9}$');

    if(!phoneRegExp.hasMatch(value)){
      return 'Invalid phone number format (9 digits required).';
    }
    return null;
  }
  static String? validateUsername(String value){
    if(value ==null) {
      return 'Username is required';

    }
    //Regular expression for validation
    final contactRegExp =RegExp(r'^[\w-\.]$');

    if(!contactRegExp.hasMatch(value as String)){
      return 'Invalid username';
    }
    return null;

  }

  static String? validateAddress(String value){
    if(value ==null) {
      return 'Address is required';

    }
    //Regular expression for validation
    // final contactRegExp =RegExp(r'^[\w-\.]$');
    //
    // if(!contactRegExp.hasMatch(value as String)){
    //   return 'Invalid username';
    // }
    return null;

  }


}