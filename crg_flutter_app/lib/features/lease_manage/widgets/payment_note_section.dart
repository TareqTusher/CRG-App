import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:flutter/material.dart';

class PaymentNoteSection extends StatelessWidget {
  const PaymentNoteSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(Strings.paymentNote, style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),
        Container(
          padding: EdgeInsets.all(16),
          height: 158,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.whiteColor),
          child: Text(
            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged", style: Styles().caption1TextRegular(AppColors.mainBlackColor).copyWith(height: 1.6),
          ),
        ),
      ],
    );
  }
}
