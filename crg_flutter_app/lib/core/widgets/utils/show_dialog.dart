import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:flutter/material.dart';

class CommonAD extends StatelessWidget {
  const CommonAD({
    super.key,
    required this.title,
    this.onClose,
    this.actions,
    this.isSearchShown,
    this.isTopSectionShown = true,
    this.contentText,
    this.icons,
    this.colors = AppColors.grey3Color,
    this.hintText,
    this.lines,
  });

  final String title;
  final String? hintText;
  final List<Widget>? actions;
  final VoidCallback? onClose;
  final bool? isSearchShown, isTopSectionShown;
  final String? contentText;
  final IconData? icons;
  final Color colors;
  final int? lines;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: icons != null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 140.0),
                  child: Text(title, style: Styles().smallBodyTextBold(AppColors.mainBlackColor)),
                ),
                IconButton(onPressed: onClose, icon: Icon(icons)),
              ],
            )
          : Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(title, style: Styles().smallBodyTextBold(AppColors.mainBlackColor)),
              ),
            ),
      backgroundColor: AppColors.whiteColor,
      actions: actions,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Constants.h16)),
      titlePadding: EdgeInsets.zero,
      elevation: 0,
      insetPadding: const EdgeInsets.all(Constants.h16),
      content: Container(
        padding: EdgeInsets.all(12),
        constraints: BoxConstraints(maxHeight: 300),
        decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(Constants.h16))),
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Container(
            width: 400,
            decoration: const BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.all(Radius.circular(Constants.h12))),
            child: contentText == null
                ? CustomTextField(borderColors: colors, hintText: hintText ?? "", lines: lines)
                : Padding(padding: const EdgeInsets.only(bottom: 18.0), child: Text(contentText ?? "")),
          ),
        ),
      ),
      contentPadding: EdgeInsets.zero,
      actionsPadding: const EdgeInsets.fromLTRB(Constants.h8, 0, Constants.h8, Constants.h8),
    );
  }
}
