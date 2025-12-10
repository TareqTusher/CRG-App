import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/input_container.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_field_title.dart';
import 'package:flutter/material.dart';

class EditServiceDetailsPage extends StatelessWidget {
  const EditServiceDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            onBack: () {
              //router.push("/serviceRequestDetails");
              router.push(Routes.serviceRequestDetails);
            },
            title: Strings.editDetails,
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFieldTitle(text: Strings.serviceRequestStatus, required: "*"),
                Constants.h8sizedBox,
                //CustomTextField(hintText: Strings.selectStatus, icons: CRGIcon1.expandLess, redOnly: true),
                InputContainer(height: 56, labelText: Strings.selectStatus, icons: CRGIcon1.expandLess),
                Constants.h16sizedBox,
                TextFieldTitle(text: Strings.serviceNote, required: "*"),
                Constants.h8sizedBox,
                CustomTextField(hintText: Strings.writeHere, lines: 5),
              ],
            ),
          ),
        ),
        bottomSheet: Padding(
          padding: const EdgeInsets.only(bottom: 40.0),
          child: SizedBox(
            height: 48,
            width: 190,
            child: CustomElevatedButton(onPressed: () {}, buttonColor: AppColors.primaryColor, buttonText: Strings.submit),
          ),
        ),
      ),
    );
  }
}
