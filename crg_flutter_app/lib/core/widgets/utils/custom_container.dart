import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.height = 70,
    this.color = AppColors.whiteColor,
    required this.title,
    this.subTitle,
    this.status,
    this.icons,
    required this.images,
    required this.onTap,
    this.arrowIcon,
  });

  final String title;
  final String? status;
  final String? subTitle;
  final IconData? icons, arrowIcon;
  final String images;
  final double height;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.grey3Color, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(color: AppColors.grey3Color, borderRadius: BorderRadius.circular(50)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.asset(images, fit: BoxFit.cover),
                        ),
                      ),

                      if (icons != null) Positioned(right: -6, top: 1, child: Icon(icons, size: 8, color: AppColors.primaryColor)),
                    ],
                  ),

                  const SizedBox(width: 12),

                  SizedBox(
                    width: status != null ? 170 : 190,
                    child: subTitle != null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(title, style: Styles().smallBodyTextMedium(AppColors.mainBlackColor), overflow: TextOverflow.ellipsis),
                              Constants.h4sizedBox,
                              Text(subTitle ?? "", style: Styles().caption1TextRegular(AppColors.mainBlackColor), overflow: TextOverflow.ellipsis),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(title, style: Styles().smallBodyTextMedium(AppColors.mainBlackColor), overflow: TextOverflow.ellipsis),

                              Icon(arrowIcon ?? null, size: 20, color: AppColors.grey1Color),
                            ],
                          ),
                  ),
                ],
              ),

              Text(status ?? "", style: Styles().caption1TextRegular(AppColors.mainBlackColor)),

              Icon(CRGIcon1.frame, size: 20, color: AppColors.grey1Color),
            ],
          ),
        ),
      ),
    );
  }
}
