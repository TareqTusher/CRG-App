import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/urls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.height = 70,
    this.color = AppColors.whiteColor,
    required this.title,
    this.dateTime,
    this.status,
    this.icons,
  });

  final String title;
  final String? status;
  final String? dateTime;
  final IconData? icons;

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                      decoration: BoxDecoration(
                        color: AppColors.grey3Color,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset(
                          "assets/images/house2.jpg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                   
                    if (icons != null)
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Icon(
                          icons,
                          size: 14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                  ],
                ),

                const SizedBox(width: 12),

               
                SizedBox(
                  width: status != null ? 120 : 180,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: Styles().smallBodyTextMedium(AppColors.mainBlackColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        dateTime ?? "",
                        style: Styles().caption1TextRegular(AppColors.mainBlackColor),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Text(
              status ?? "",
              style: Styles().caption1TextRegular(AppColors.mainBlackColor),
            ),

            SvgPicture.asset(
              SvgUrls.arrow,
              height: 12,
              width: 6,
              colorFilter: ColorFilter.mode(AppColors.grey1Color, BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }
}
