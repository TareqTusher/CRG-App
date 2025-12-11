import 'package:crg_flutter_app/core/theme/colors.dart';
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
    this.borderColor = AppColors.primaryColor,
    this.buttonTextColor = AppColors.whiteColor,
  });

  final double? buttonHeight, buttonWidth;
  final Function()? onPressed;
  final Color buttonColor, borderColor;
  final dynamic buttonText;
  final double? radius;
  final double? fontSize;
  final Color buttonTextColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.all(Radius.circular(radius!)),
      color: buttonColor,
      child: Container(
        height: buttonHeight,
        width: buttonWidth,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(radius!),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.all(Radius.circular(radius!)),
          child: Center(
            child: Text(
              buttonText ?? "Button",
              style: TextStyle(color: buttonTextColor, fontWeight: FontWeight.w500, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}
