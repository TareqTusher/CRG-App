import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_field_title.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_filed_row.dart';
import 'package:flutter/material.dart';

class PropertyWidget extends StatelessWidget {
  const PropertyWidget({super.key});

  @override
  Widget build(BuildContext context) {
     return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFieldTitle(text: Strings.propertyName, required: "*"),
        Constants.h8sizedBox,
        CustomTextField(hintText: Strings.propertyName),
        Constants.h16sizedBox,
        TextFieldTitle(text: Strings.propertyAddress, required: "*"),
        Constants.h8sizedBox,
        CustomTextField(hintText: Strings.propertyAddress),
        Constants.h16sizedBox,
        TextFieldTitle(text: Strings.propertyType, required: "*"),
        Constants.h8sizedBox,
        CustomTextField(hintText: Strings.propertyType),
        Constants.h16sizedBox,
        TextFieldTitle(text: Strings.propertyStyle, required: "*"),
        Constants.h8sizedBox,
        CustomTextField(hintText: Strings.propertyStyle),
        Constants.h16sizedBox,
        TextFiledRow(title1: Strings.yourBuild, title2: Strings.size, hintText1: Strings.yourBuild, hintText2: Strings.size),
        Constants.h30sizedBox,
      ],
    );;
  }
}