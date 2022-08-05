import 'package:crg_flutter_app/utils/constants/imports.dart';

class CommonItemContainer extends StatelessWidget {
  const CommonItemContainer({
    Key? key,
    this.title,
    this.subtitle,
    this.onPress,
    this.leading,
    this.trailing,
    this.itemColor = cWhiteColor,
    this.borderColor = cWhiteColor,
    this.isNew = false,
    this.textStyle,
  }) : super(key: key);

  final String? title, subtitle;
  final Function()? onPress;
  final Widget? leading, trailing;
  final Color itemColor, borderColor;
  final TextStyle? textStyle;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: itemColor,
        border: Border.all(color: borderColor, width: 1),
        borderRadius: k10BorderRadius,
      ),
      width: width,
      child: ClipRRect(
        borderRadius: k10BorderRadius,
        child: TextButton(
          style: kTextButtonStyle,
          onPressed: () {},
          child: Padding(
            padding: const EdgeInsets.all(kSmallPaddingUnit * 3),
            child: Row(
              children: [
                if (leading != null)
                  Padding(
                    padding: const EdgeInsets.only(right: kSmallPaddingUnit * 3),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        leading!,
                        if (isNew) const CircleAvatar(backgroundColor: cPrimaryColor, radius: kDotIndicatorDiameter * .5),
                      ],
                    ),
                  ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          overflow: TextOverflow.ellipsis,
                          style: textStyle ?? smallSubTitleTextStyle(cMainBlackColor),
                        ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          overflow: TextOverflow.ellipsis,
                          style: textStyle ?? smallBodyTextStyle(cGrey1Color),
                        ),
                    ],
                  ),
                ),
                if (trailing != null)
                  Padding(
                    padding: const EdgeInsets.only(left: kSmallPaddingUnit * 3),
                    child: trailing!,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
