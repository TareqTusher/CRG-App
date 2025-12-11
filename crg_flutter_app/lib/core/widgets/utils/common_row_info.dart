import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/model/property_manage/property_details_model.dart';
import 'package:flutter/material.dart';

class CommonRowInfo extends StatelessWidget {
  const CommonRowInfo({super.key, required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    PropertyDetails? propertyDetails;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Styles().caption1TextRegular(AppColors.grey1Color)),
        Text(value, style: Styles().caption1TextRegular(AppColors.mainBlackColor)),
      ],
    );
  }
}
