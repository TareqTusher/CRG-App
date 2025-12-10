import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';

import 'package:crg_flutter_app/core/widgets/utils/custom_round_button.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.action,
    required this.onBack,
    this.isCenterTitle,

    this.leadingWidget,
    this.iconData,
    this.backgroundColor = AppColors.grey2Color,
  });

  final dynamic title;
  final Widget? leadingWidget;
  final List<Widget>? action;
  final Function()? onBack;
  final bool? isCenterTitle;
  final IconData? iconData;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: isCenterTitle ?? true,
      automaticallyImplyLeading: true,
      elevation: 0,
      backgroundColor: backgroundColor,
      title: (title is String) ? Text(title.toString(), style: Styles().subTitleSemiBold(AppColors.mainBlackColor)) : title,
      leading:
          leadingWidget ??
          (onBack != null
              ? Center(
                  child: CustomRoundedButton(
                    buttonColor: AppColors.mainBlackColor,
                    widget: IconButton(
                      onPressed: onBack,
                      icon: Icon(CRGIcon1.leftArrow, size: 20, color: AppColors.mainBlackColor),
                    ),
                  ),
                )
              : null),
      actions: action,
    );
  }
}
