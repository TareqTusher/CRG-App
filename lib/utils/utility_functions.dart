import 'dart:developer';
import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:intl/intl.dart';

void heightWidthKeyboardValue(context) {
  height = MediaQuery.of(context).size.height;
  width = MediaQuery.of(context).size.width;
  statusBarHeight = MediaQuery.of(context).viewPadding.top;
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

//* info:: date formate
dateFormat(date) {
  if ((date.toString().contains(RegExp(r'[a-z]')))) return date;
  var data = (date is DateTime) ? date : DateTime.parse(date);
  final DateFormat appFormatter = DateFormat("d MMM, yyyy" /*, appLang['langCode']*/);
  return appFormatter.format(data);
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
