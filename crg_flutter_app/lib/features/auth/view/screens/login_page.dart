import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,

        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: CustomElevatedButton(
                          onPressed: () {},
                          radius: 100,
                          buttonHeight: 100,
                          buttonWidth: 100,
                          buttonText: Strings.appName,
                          fontSize: 24,
                        ),
                      ),

                      Constants.h30sizedBox,
                      Text(Strings.logIn, style: Styles().subTitleSemiBold(AppColors.mainBlackColor)),
                    ],
                  ),

                  Constants.h40sizedBox,
                  Text(Strings.email, style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),
                  Constants.h8sizedBox,
                  CustomTextField(hintText: Strings.typeEmail),
                  Constants.h24sizedBox,
                  Text(Strings.pass, style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),
                  Constants.h8sizedBox,
                  CustomTextField(hintText: Strings.typePass),
                  Constants.h40sizedBox,
                  CustomElevatedButton(
                    buttonHeight: 48,
                    buttonWidth: double.infinity,
                    onPressed: () {
                      router.push(Routes.homePage);
                    },
                    buttonText: Strings.logIn,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
