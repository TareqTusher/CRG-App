import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:flutter/material.dart';

class ServiceRequestWidget extends StatelessWidget {
  const ServiceRequestWidget({super.key, required this.title, required this.dateTime});
  final String title;
  final String dateTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset("assets/images/house2.jpg", fit: BoxFit.cover, height: 46, width: 46),
            ),
            Constants.h8sizedBox,
            Text(title, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),

            Text(dateTime, style: Styles().caption1TextRegular(AppColors.grey1Color)),
          ],
        ),
      ),
    );
  }
}
