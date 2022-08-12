import 'dart:developer';

import 'package:crg_flutter_app/utils/constants/imports.dart';

void heightWidthKeyboardValue(context) {
  height = MediaQuery.of(context).size.height;
  width = MediaQuery.of(context).size.width;
  keyboardValue = MediaQuery.of(context).viewInsets.bottom;
}

double getPaddingTop(context) => MediaQuery.of(context).padding.top;

void unfocus(context) {
  FocusScope.of(context).unfocus();
}

void ll(message) {
  log(message.toString());
}

extension CapitalizeExtension on String {
  String get capitalizeFirstOfEach => split(" ").map((str) => str.capitalize).join(" ");
}

// show alert dialog
Future<dynamic> showAlertDialog({context, child}) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (ctx) => child,
  );
}

//* info:: calendar theme
Widget calendarTheme(BuildContext context, Widget? child) {
  return Theme(
    data: ThemeData.light().copyWith(
      primaryColor: cGrey1Color,
      colorScheme: const ColorScheme.light(
        primary: cPrimaryColor,
      ).copyWith(secondary: cGrey1Color),
    ),
    child: child ?? const Text(""),
  );
}

