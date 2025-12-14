import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/show_dialog.dart';
import 'package:crg_flutter_app/features/notification_manage/widgets/notification_info_section.dart';
import 'package:crg_flutter_app/features/notification_manage/widgets/title_description_section.dart';
import 'package:flutter/material.dart';

class FromMeNotificationDetailsPage extends StatelessWidget {
  const FromMeNotificationDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            onBack: () {},
            leftBackButton: () => router.push(Routes.notificationManage),
            title: Strings.details,
            action: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CommonAD(
                        title: Strings.writeEmail,

                        actions: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: CustomElevatedButton(onPressed: () {}, buttonText: Strings.share, buttonHeight: 48, buttonWidth: 120),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                icon: Icon(CRGIcon1.share, color: AppColors.grey1Color, size: 20),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                NotificationInfoSection(), 
                
                Constants.h16sizedBox, TitleDescriptionSection()],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(20),
          child: CustomElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return CommonAD(
                    title: Strings.confirmation,
                    contentText: Strings.deleteConfirmationText,
                    icons: Icons.cancel,
                    onClose: router.pop,
                    actions: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: CustomElevatedButton(
                            onPressed: () {},
                            buttonText: Strings.delete,

                            buttonHeight: 48,
                            buttonWidth: 120,
                            buttonColor: AppColors.redColor,
                            borderColor: AppColors.redColor,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },

            buttonHeight: 48,
            buttonWidth: 120,
            buttonText: Strings.delete,
            borderColor: AppColors.redColor,
            buttonColor: AppColors.redColor,
          ),
        ),
      ),
    );
  }
}






