import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';

class AppStyle {

// static fluttertoast(String msg, Color c) {
//   return Fluttertoast.showToast(
//     msg: msg,
//     toastLength: Toast.LENGTH_LONG,
//     gravity: ToastGravity.BOTTOM,
//     timeInSecForIosWeb: 2,
//     backgroundColor: c,
//     textColor: Colors.white,
//     fontSize: 16.0,
//   );
// }
// static Size sizes = const Size(0, 0);
  static showSnackBar(BuildContext context, String msg, Color backgroundColor) {
    final snackBar = SnackBar(
      backgroundColor: backgroundColor,
      content: Text(msg),
      duration: const Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }



  static TextStyle textStyles(Color? c, double fontSize, bool bold) {
    return TextStyle(
      // fontFamily: "Roboto Regular",
      color: c,
      fontSize: fontSize,
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      fontFamily: 'OpenSans',
    );
  }
}
