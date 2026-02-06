import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart';

class TDeviceUtils {
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  static Future<void> setStatusBarColor(Color color) async{
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: color)
    );
  }

  static bool isLandscapeOrientation(BuildContext context){
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom == 0;
  }

  static bool isPortraitOrientation(BuildContext context){
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom != 0;
  }
  
  static void setFullScreen(bool enable){
    SystemChrome.setEnabledSystemUIMode(enable ? SystemUiMode.immersive : SystemUiMode.edgeToEdge);
  }

  static double getScreenHeight(){
    return MediaQuery.of(context as BuildContext).size.height;
}

  static double getScreenWidth(){
    return MediaQuery.of(context as BuildContext).size.width;
  }
  static double getPixelRatio(){
    return MediaQuery.of(context as BuildContext).devicePixelRatio;
  }

  static double getBottomNavigationBarHeight(){
    return MediaQuery.of(context! as BuildContext).padding.top;
  }

  // static bool isAndroid(){
  //   return platform.isAndroid;
  // }
  // static bool isIOS(){
  //   return platform.isIOS;
  // }
  //
  // static void launchUrl(String url)async{
  //   if(await canLaucnhedUrlString(url)){
  //     await launchUrlString(url);
  //   }else{
  //     throw 'Could not launch $url';
  //   }
  // }
}
