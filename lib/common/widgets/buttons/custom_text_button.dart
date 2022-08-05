import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({
    required this.onPressed,
    required this.text,
    this.textStyle,
    this.isIconExits,
    Key? key,
  }) : super(key: key);

  final VoidCallback? onPressed;
  final String text;
  final TextStyle? textStyle;
  final bool? isIconExits;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: kTextButtonStyle,
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: k8Padding, vertical: kSmallPaddingUnit),
        child: Text(
          text,
          style: textStyle ?? captionTextStyle(cPrimaryColor),
        ),
      ),
    );
  }
}
