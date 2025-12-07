import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:flutter/material.dart';

class CustomRoundedButton extends StatelessWidget {
  const CustomRoundedButton({super.key, this.buttonSize, this.widget, this.onPressed, this.buttonColor = AppColors.amberColor});
  final double? buttonSize;
  final Widget? widget;
  final Color? buttonColor;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttonSize ?? 20,
      width: buttonSize ?? 20,

      child: Align(alignment: Alignment.centerLeft, child: widget),
    );
  }
}
