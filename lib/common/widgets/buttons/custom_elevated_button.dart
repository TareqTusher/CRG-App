import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomElevatedButton extends StatelessWidget {
  final dynamic label;
  final GestureTapCallback? onPressed;
  final double? buttonWidth, buttonHeight;
  final Color buttonColor;
  final Color? borderColor, iconColor;
  final bool isButtonInPopUp, autoFocus, isTextButton, isSmall;
  final IconData? labelIcon;
  final TextStyle? textStyle;

  const CustomElevatedButton(
      {Key? key,
      this.buttonColor = cPrimaryColor,
      this.iconColor = cGrey1Color,
      this.borderColor,
      required this.label,
      this.onPressed,
      this.buttonWidth,
      this.labelIcon,
      this.buttonHeight = kButtonHeight,
      this.isButtonInPopUp = true,
      this.autoFocus = false,
      this.isTextButton = false,
      this.isSmall = false,
      this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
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
        backgroundColor: isTextButton ? cWhiteColor : ((onPressed == null) ? cGrey3Color : buttonColor),
        splashFactory: InkSplash.splashFactory,
        side: BorderSide(color: isTextButton ? cWhiteColor : ((onPressed == null) ? cGrey3Color : (borderColor ?? buttonColor)), width: 1),
      ).copyWith(overlayColor: MaterialStateProperty.all(cGrey1Color.withOpacity(.2))),
      child: Container(
        constraints: (isTextButton || isSmall) ? null : const BoxConstraints(maxWidth: kButtonMaxWidth, minWidth: kButtonHeight),
        height: (isTextButton || isSmall) ? null : buttonHeight,
        child: Center(
          child: label is String
              ? Text(
                  label,
                  textAlign: TextAlign.center,
                  style: isTextButton ? captionTextStyle(cPrimaryColor) : (textStyle ?? ((onPressed == null) ? subTitleTextStyle(cGrey1Color) : subTitleTextStyle(cWhiteColor))),
                )
              : Icon(
                  label,
                  color: iconColor,
                  size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                ),
        ),
      ),
    );
  }
}
