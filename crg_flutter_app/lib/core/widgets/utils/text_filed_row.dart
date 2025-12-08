import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_field_title.dart';
import 'package:flutter/material.dart';

class TextFiledRow extends StatelessWidget {
  const TextFiledRow({super.key, required this.title1, required this.title2, required this.hintText1, required this.hintText2});
  final String title1;

  final String hintText1;
  final String title2;
  final String hintText2;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.425,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFieldTitle(text: title1, required: "*"),
              Constants.h8sizedBox,
              CustomTextField(hintText: hintText1),
            ],
          ),
        ),
        SizedBox(width: 20),
        SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.425,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              TextFieldTitle(text: title2, required: "*"),
              Constants.h8sizedBox,
              CustomTextField(hintText: hintText2),
            ],
          ),
        ),
      ],
    );
  }
}
