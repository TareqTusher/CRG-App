import 'package:crg_flutter_app/utils/constants/imports.dart';

class DetailsRowContent extends StatelessWidget {
  const DetailsRowContent({
    required this.label,
    required this.text,
    this.textStyle,
    Key? key,
  }) : super(key: key);

  final String label, text;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label + ':',
          style: captionTextStyle(cGrey1Color),
        ),
        kW20sizedBox,
        Text(
          text,
          style: textStyle ?? smallBodyTextStyle(cMainBlackColor),
        ),
      ],
    );
  }
}
