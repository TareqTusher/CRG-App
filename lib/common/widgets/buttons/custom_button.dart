import 'package:crg_flutter_app/common/common_imports.dart';

class CustomButton extends StatelessWidget {
  final dynamic label;
  final GestureTapCallback? onPressed;
  final double? buttonWidth, buttonHeight, iconSize;
  final Color buttonColor;
  final Color? borderColor, iconColor;
  final bool isButtonInPopUp, autoFocus, isTextButton, isSmall;
  final IconData? labelIcon;
  final TextStyle? labelTextStyle;

  const CustomButton(
      {Key? key,
      this.buttonColor = cPrimaryColor,
      this.iconColor = cGrey1Color,
      this.borderColor,
      this.iconSize,
      required this.label,
      this.onPressed,
      this.buttonWidth,
      this.labelIcon,
      this.buttonHeight = kButtonHeight,
      this.isButtonInPopUp = true,
      this.autoFocus = false,
      this.isTextButton = false,
      this.isSmall = false,
      this.labelTextStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: (isTextButton || isSmall) ? const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 3, vertical: k8Padding) : EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: (label is IconData)
              ? const CircleBorder()
              : RoundedRectangleBorder(
                  borderRadius: isSmall ? kCircularHeadedButtonBorderRadius : k10BorderRadius,
                ),
          backgroundColor: (isTextButton || label is IconData)
              ? cTransparentColor
              : (onPressed == null)
                  ? cGrey3Color
                  : buttonColor,
          splashFactory: InkSplash.splashFactory,
          side: BorderSide(
              color: (isTextButton || label is IconData)
                  ? cTransparentColor
                  : (onPressed == null)
                      ? cGrey3Color
                      : (borderColor ?? buttonColor),
              width: 1),
        ).copyWith(overlayColor: MaterialStateProperty.all(cGrey1Color.withOpacity(.2))),
        child: Container(
          constraints: (isTextButton || isSmall)
              ? null
              : BoxConstraints(
                  maxWidth: (label is IconData) ? kButtonHeight : kButtonMaxWidth,
                  minWidth: kButtonHeight,
                ),
          height: (isTextButton || isSmall) ? null : buttonHeight,
          width: (isTextButton || isSmall) ? null : buttonWidth,
          child: Center(
            child: label is String
                ? Text(
                    label,
                    textAlign: TextAlign.center,
                    style: labelTextStyle ?? (isTextButton ? captionTextStyle(cPrimaryColor) : ((onPressed == null) ? subTitleTextStyle(cGrey1Color) : subTitleTextStyle(cWhiteColor))),
                  )
                : label is IconData
                    ? Icon(
                        label,
                        color: iconColor,
                        size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                      )
                    : label,
          ),
        ),
      ),
    );
  }
}
