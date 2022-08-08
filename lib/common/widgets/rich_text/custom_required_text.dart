import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomRequiredText extends StatelessWidget {
  const CustomRequiredText({
    required this.text,
    this.subText = "*",
    this.textStyle,
    this.subTextStyle,
    Key? key,
  }) : super(key: key);

  final String text;
  final String subText;
  final TextStyle? textStyle, subTextStyle;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: text,
        style: textStyle ?? subTitleTextStyle(cMainBlackColor),
        children: <TextSpan>[
          TextSpan(
            text: "*",
            style: subTextStyle ?? subTitleTextStyle(cWarningColor),
          ),
        ],
      ),
    );
  }
}
