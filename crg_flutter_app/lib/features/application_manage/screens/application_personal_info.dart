import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/application_manage/widgets/action_section.dart';
import 'package:crg_flutter_app/features/application_manage/widgets/current_employee_information_section.dart';
import 'package:crg_flutter_app/features/application_manage/widgets/current_residence_section.dart';
import 'package:crg_flutter_app/features/application_manage/widgets/emergency_contact_section.dart';
import 'package:crg_flutter_app/features/application_manage/widgets/previous_employment_information.dart';
import 'package:flutter/material.dart';

class ApplicationPersonalInfo extends StatelessWidget {
  const ApplicationPersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(leftBackButton: () => router.push(Routes.applicationDetails), onBack: () {}, title: Strings.name),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                CustomContainer(title: Strings.name, images: "assets/images/house2.jpg", onTap: () {}),

                Constants.h16sizedBox,
                CurrentResidenceSection(),
                Constants.h8sizedBox,
                CurrentEmploymentInformationSection(),
                Constants.h8sizedBox,

                PreviousEmploymentInformationSection(),
                Constants.h8sizedBox,

                EmergencyContactSection(),
                Constants.h8sizedBox,

                ActionSection(),
              ],
            ),
          ),
        ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomElevatedButton(
                buttonColor: AppColors.whiteColor,
                borderColor: AppColors.redColor,
                buttonWidth: 120,
                buttonHeight: 48,
                onPressed: () {},
                buttonText: "Reject",
                buttonTextColor: AppColors.redColor,
              ),
              CustomElevatedButton(buttonHeight: 48, buttonWidth: 120, onPressed: () {}, buttonText: "Accept"),
            ],
          ),
        ),
      ),
    );
  }
}
