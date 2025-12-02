import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key, this.height = 70, this.width, this.color = AppColors.whiteColor, required this.title, this.dateTime});
  final String title;
  final DateTime? dateTime;

  final double height;
  final double? width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width!,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),

        border: Border.all(color: AppColors.grey3Color, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 46,
                width: 46,
                child: ClipRRect(borderRadius: BorderRadiusGeometry.circular(30), child: Image.asset("assets/images/home.png")),
              ),
              SizedBox(width: 12),
              Column(
                children: [
                  Text(title, style: Styles().smallBodyTextMedium(AppColors.mainBlackColor)),
                  Text(dateTime.toString()),
                ],
              ),
              Icon(Icons.arrow_back, size: 16, color: AppColors.grey1Color),
            ],
          ),
        ],
      ),
    );
  }
}
