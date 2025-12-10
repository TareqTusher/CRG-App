import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.buttonHeight,
    this.buttonWidth,
    required this.onPressed,
    this.buttonColor = AppColors.primaryColor,
    this.buttonText,
    this.radius = 10,
    this.fontSize,
  });

  final double? buttonHeight, buttonWidth;
  final Function()? onPressed;
  final Color? buttonColor;
  final dynamic buttonText;
  final double? radius;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.all(Radius.circular(radius!)),
      color: buttonColor,
      child: Container(
        height: buttonHeight,
        width: buttonWidth,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius!)),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.all(Radius.circular(radius!)),
          child: Center(
            child: Text(
              buttonText ?? "Button",
              style: Styles().largeBodyTextMedium(AppColors.whiteColor).copyWith(fontSize: fontSize, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
