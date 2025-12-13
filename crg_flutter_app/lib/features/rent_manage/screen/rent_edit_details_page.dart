import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/input_container.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_field_title.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_filed_row.dart';
import 'package:flutter/material.dart';

class RentManageEditDetailsPage extends StatelessWidget {
  const RentManageEditDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(onBack: () {}, leftBackButton: () => router.push(Routes.rentMangeDetails), title: Strings.details),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFieldTitle(text: "User", required: "*"),
                Constants.h8sizedBox,
                InputContainer(height: 56, labelText: "Select Property"),
                Constants.h16sizedBox,
                TextFieldTitle(text: "Property", required: "*"),
                Constants.h8sizedBox,
                InputContainer(height: 56, labelText: "Select Property", icons: CRGIcon1.expandLess),
                Constants.h16sizedBox,

                TextFiledRow(title1: "Paid Amount", title2: "Due Amount", hintText1: "\$1000", hintText2: "\$10"),
                Constants.h16sizedBox,
                TextFiledRow(title1: "Month", title2: "Payment Date", hintText1: "\$1000", hintText2: "\$10"),
                Constants.h16sizedBox,
                InputContainer(height: 56, labelText: "Due Payment Consider", icons: CRGIcon1.expandLess),
                Constants.h16sizedBox,
                TextFieldTitle(text: "Payment Note", required: "*"),
                Constants.h8sizedBox,
                CustomTextField(hintText: Strings.writeHere, lines: 5),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(20),
          child: CustomElevatedButton(buttonHeight: 48, buttonWidth: 120, onPressed: () {}, buttonText: Strings.saveChange),
        ),
      ),
    );
  }
}
