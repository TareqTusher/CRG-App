import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.buttonHeight,
    this.buttonWidth,
    required this.onPressed,
    this.buttonColor = AppColors.primaryColor,
    this.buttonText,
    this.radius=10,
  });

  final double? buttonHeight, buttonWidth;
  final Function()? onPressed;
  final Color? buttonColor;
  final dynamic buttonText;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      color: buttonColor,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius!),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          child: SizedBox(
            height: buttonHeight,
            width: buttonWidth,
            child: Center(child: Text(buttonText ?? "Button", style: Styles().largeBodyTextMedium(AppColors.whiteColor))),
          ),
        ),
      ),
    );
  }
}
