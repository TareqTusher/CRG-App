import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class PopUpMenuItems extends StatelessWidget {
  const PopUpMenuItems({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Styles().smallBodyTextRegular(AppColors.mainBlackColor));
  }
}
