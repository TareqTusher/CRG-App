import 'package:crg_flutter_app/common/common_imports.dart';

class DetailsRowContent extends StatelessWidget {
  const DetailsRowContent({
    required this.leftText,
    required this.rightText,
    this.rightTextStyle,
    this.leftTextStyle,
    Key? key,
  }) : super(key: key);

  final String leftText;
  final dynamic rightText;
  final TextStyle? rightTextStyle, leftTextStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            leftText,
            style: leftTextStyle ?? captionTextStyle(cGrey1Color),
          ),
        ),
        kW20sizedBox,
        Expanded(
          child: rightText is Widget
              ? rightText
              : Text(
                  rightText,
                  textAlign: TextAlign.end,
                  style: rightTextStyle ?? smallBodyTextStyle(cMainBlackColor),
                ),
        ),
      ],
    );
  }
}
