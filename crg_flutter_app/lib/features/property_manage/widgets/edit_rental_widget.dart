import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_field_title.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_filed_row.dart';
import 'package:flutter/material.dart';

class RentalWidget extends StatelessWidget {
  const RentalWidget({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       Constants.h30sizedBox,
                TextFieldTitle(text: Strings.rentalRent, required: "*"),
                Constants.h8sizedBox,
                CustomTextField(hintText: Strings.rentalRent),
                Constants.h16sizedBox,
                TextFieldTitle(text: Strings.rentalDepositAmount, required: "*"),
                Constants.h8sizedBox,
                CustomTextField(hintText: Strings.rentalDepositAmount),
                Constants.h16sizedBox,

                TextFiledRow(title1: Strings.lateFeeAmount, title2: Strings.petsAllowed, hintText1: Strings.lateFeeAmount, hintText2: Strings.petsAllowed),

                Constants.h16sizedBox,

                TextFiledRow(
                  title1: Strings.numberOfBedroom,
                  title2: Strings.numberOfBathroom,
                  hintText1: Strings.numberOfBedroom,
                  hintText2: Strings.numberOfBathroom,
                ),

                Constants.h16sizedBox,
                TextFiledRow(
                  title1: Strings.parkingFacility,
                  title2: Strings.airCondition,
                  hintText1: Strings.parkingFacility,
                  hintText2: Strings.airCondition,
                ),

                Constants.h16sizedBox,
                TextFieldTitle(text: Strings.propertyDesc, required: "*"),
                Constants.h8sizedBox,
                CustomTextField(lines: 5, hintText: Strings.propertyDescription),

                Constants.h16sizedBox,
                TextFieldTitle(text: Strings.googleMapURL, required: "*"),
                Constants.h8sizedBox,
                CustomTextField(lines: 5, hintText: Strings.googleMapURL),
              ],
    );
      
    
  
  }
}