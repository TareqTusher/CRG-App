import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class InputContainer extends StatelessWidget {
  const InputContainer({super.key, this.hintText, this.labelText, this.icons, this.onTap, this.height});
  final String? hintText;
  final String? labelText;
  final IconData? icons;
  final VoidCallback? onTap;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: height,
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: AppColors.grey3Color),
      child: labelText == null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(hintText ?? "", style: Styles().smallBodyTextRegular(AppColors.grey1Color)),
                InkWell(
                  onTap: onTap,
                  child: Icon(icons, size: 20, color: AppColors.grey1Color),
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(labelText!, style: Styles().smallBodyTextRegular(AppColors.grey5Color)),
                InkWell(
                  onTap: onTap,
                  child: Icon(icons, size: 20, color: AppColors.grey1Color),
                ),
              ],
            ),
    );
  }
}
