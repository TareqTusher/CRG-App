import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class TextFieldTitle extends StatelessWidget {
  const TextFieldTitle({super.key, required this.text, this.required});
  final String text;
  final String? required;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: text, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),
          TextSpan(
            text: required,
            style: TextStyle(color: AppColors.redColor),
          ),
        ],
      ),
    );
  }
}
