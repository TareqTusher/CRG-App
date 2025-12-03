import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:flutter/material.dart';

class CommonCard extends StatelessWidget {
  const CommonCard({super.key, required this.title, required this.totalSize, required this.totalBeds, required this.amount, this.lease});
  final String title;
  final String? lease;
  final int totalSize;
  final int totalBeds;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 234,
      width: 256,
      decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 150,
                  width: 230,
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                  //child: SvgPicture.asset(SvgUrls.house, fit: BoxFit.cover),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(10),
                    child: Image.asset("assets/images/house2.jpg", fit: BoxFit.cover, height: 200, width: 200),
                  ),
                ),
                lease != null
                    ? Positioned(
                        bottom: 4,
                        right: 4,
                        child: Container(
                          height: 32,
                          width: 86,
                          decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(30)),
                          child: Center(child: Text(lease ?? "", style: Styles().smallBodyTextRegular(AppColors.whiteColor))),
                        ),
                      )
                    : SizedBox(),
              ],
            ),

            Constants.h8sizedBox,
            Text(title, style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),
            Constants.h8sizedBox,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("$totalSize sqf", style: Styles().smallBodyTextRegular(AppColors.grey1Color)),
                Text("$totalBeds Beds", style: Styles().smallBodyTextRegular(AppColors.grey1Color)),
                Text("\$ $amount", style: Styles().smallBodyTextSemibold(AppColors.primaryColor)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
