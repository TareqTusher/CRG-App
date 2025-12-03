import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:flutter/material.dart';

class CommonTitleSection extends StatelessWidget {
  const CommonTitleSection({super.key, required this.title, required this.iconText, required this.onTap});
  final String title;
  final String iconText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Styles().subTitleSemiBold(AppColors.mainBlackColor)),
        InkWell(
          onTap: onTap,
          child: Text(iconText, style: Styles().caption1TextRegular(AppColors.primaryColor)),
        ),
      ],
    );
  }
}
