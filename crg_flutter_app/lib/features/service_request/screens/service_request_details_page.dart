import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/service_request/widgets/service_info_section.dart';
import 'package:crg_flutter_app/features/service_request/widgets/service_request_details_section.dart';
import 'package:flutter/material.dart';

class ServiceRequestDetailsPage extends StatelessWidget {
  const ServiceRequestDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            onBack: () => router.push(Routes.serviceRequestPage),
            title: Strings.serviceRequestDetails,
            action: [InkWell(onTap: () => router.push(Routes.editServiceDetails), child: Icon(CRGIcon1.edit))],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(Strings.serviceInfo, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),
                Constants.h16sizedBox,
                ServiceInfoSection(),
                Constants.h16sizedBox,
                ServiceRequestDetailsSection(),
                Constants.h20sizedBox,
                Center(
                  child: SizedBox(
                    height: 48,
                    width: 190,
                    child: CustomElevatedButton(onPressed: () {}, buttonText: Strings.delete, buttonColor: AppColors.redColor),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
