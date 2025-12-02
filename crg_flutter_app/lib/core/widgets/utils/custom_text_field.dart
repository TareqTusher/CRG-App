import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hintText, this.colors = AppColors.grey1Color, this.icons, this.length});
  final String hintText;
  final Color colors;
  final IconData? icons;
  final int? length;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLength: length,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: Styles().smallBodyTextRegular(colors),
        filled: true,
        fillColor: AppColors.grey3Color,

        suffixIcon: Icon(icons, color: AppColors.grey1Color, size: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
      ),
    );
  }
}
