import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.colors = AppColors.grey1Color,
    this.icons,
    this.length,
    this.lines,
    this.redOnly = false,
    this.borderColors = AppColors.grey3Color,
  });
  final String hintText;
  final Color colors, borderColors;

  final IconData? icons;
  final int? length;
  final int? lines;
  final bool redOnly;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: redOnly,
      maxLines: lines,
      maxLength: length,

      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: Styles().smallBodyTextRegular(colors),
        filled: true,
        fillColor: AppColors.grey3Color,
        suffixIcon: Icon(icons, color: AppColors.grey1Color, size: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColors),
        ),
      ),
    );
  }
}
