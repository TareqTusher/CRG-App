import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CommonTitle extends StatelessWidget {
  const CommonTitle({super.key, required this.titleText});
  final String titleText;

  @override
  Widget build(BuildContext context) {
    return Text(titleText, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor));
  }
}
