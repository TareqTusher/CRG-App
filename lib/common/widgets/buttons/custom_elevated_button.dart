import 'package:crg_flutter_app/utils/constants/imports.dart';

class CustomElevatedButton extends StatelessWidget {
  final String label;
  final GestureTapCallback? onPressed;
  final double? buttonWidth;
  final double? buttonHeight;
  final Color buttonColor;
  final Color? borderColor;
  final bool isButtonInPopUp, isCircularHead, autoFocus, isPadding;
  final IconData? labelIcon;
  final TextStyle? textStyle;

  const CustomElevatedButton(
      {Key? key,
      this.buttonColor = cPrimaryColor,
      this.borderColor,
      required this.label,
      this.onPressed,
      this.buttonWidth,
      this.labelIcon,
      this.buttonHeight,
      this.isCircularHead = false,
      this.isButtonInPopUp = true,
      this.autoFocus = false,
      this.isPadding = false,
      this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          elevation: MaterialStateProperty.all(0),
          padding: MaterialStateProperty.all(EdgeInsets.zero),
          minimumSize: MaterialStateProperty.all(Size.zero),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: MaterialStateProperty.resolveWith<OutlinedBorder?>((Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return RoundedRectangleBorder(
                borderRadius: isCircularHead ? kCircularHeadedButtonBorderRadius : k10BorderRadius,
                side: const BorderSide(color: cGrey3Color, width: 1),
              );
            }
            return RoundedRectangleBorder(
              borderRadius: isCircularHead ? kCircularHeadedButtonBorderRadius : k10BorderRadius,
              side: BorderSide(color: borderColor ?? buttonColor, width: 1),
            );
          }),
          backgroundColor: MaterialStateProperty.resolveWith<Color>((Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return cGrey3Color;
            }
            return buttonColor;
          }),
          splashFactory: InkRipple.splashFactory,
        ),
        child: Container(
          constraints: BoxConstraints(maxWidth: width * .5),
          height: buttonHeight ?? kButtonHeight,
          width: buttonWidth ?? width,
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: textStyle ??
                  MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
                    if (states.contains(MaterialState.disabled)) {
                      return subTitleTextStyle(cGrey1Color);
                    }
                    return subTitleTextStyle(cWhiteColor);
                  }),
              // style:
            ),
          ),
        ),
      ),
    );
  }
}
