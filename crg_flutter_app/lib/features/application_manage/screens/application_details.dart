import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/show_dialog.dart';
import 'package:crg_flutter_app/features/application_manage/widgets/application_information_widget.dart';
import 'package:flutter/material.dart';

class ApplicationDetails extends StatelessWidget {
  const ApplicationDetails({super.key, this.contentText});
  final String? contentText;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            onBack: () {},
            leftBackButton: () => router.push(Routes.applicationManage),
            title: Strings.applicationDetails,
            action: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CommonAD(
                        onClose: () => router.pop(),

                        title: "Add Remarks",
                        actions: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: CustomElevatedButton(buttonHeight: 48, buttonWidth: 120, onPressed: () {}, buttonText: Strings.save),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                icon: Icon(Icons.message, color: AppColors.grey1Color),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomContainer(title: "Shohag Noor", images: "assets/images/house2.jpg", onTap: () => router.push(Routes.applicationPersonalInfo)),

                Constants.h16sizedBox,
                Text(Strings.applicationInfo, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),
                Constants.h12sizedBox,
                ApplicationDetailsWidget(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(20),

          child: CustomElevatedButton(
            buttonHeight: 48,
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return CommonAD(
                    onClose: () => router.pop(),
                    title: "Confirmation",
                    actions: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: CustomElevatedButton(
                            borderColor: AppColors.redColor,
                            buttonHeight: 48,
                            buttonWidth: 120,
                            onPressed: () {},
                            buttonText: Strings.save,
                            buttonColor: AppColors.redColor,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
            borderColor: AppColors.redColor,
            buttonText: Strings.delete,
            buttonColor: AppColors.redColor,
          ),
        ),
      ),
    );
  }
}
