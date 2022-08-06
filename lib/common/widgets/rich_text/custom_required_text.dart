import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomRequiredText extends StatelessWidget {
  const CustomRequiredText({required this.text, Key? key}) : super(key: key);

  final String text;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: text,
        style: subTitleTextStyle(cMainBlackColor),
        children: <TextSpan>[
          TextSpan(
            text: "*",
            style: subTitleTextStyle(cWarningColor),
          ),
        ],
      ),
    );
  }
}
