import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/main_screen/main_screen.dart';
import 'package:flutter/gestures.dart';

class Login extends StatelessWidget {
  Login({Key? key}) : super(key: key);

  final HomeController _homeController = Get.find<HomeController>();
  final GlobalController _globalController = Get.find<GlobalController>();

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: statusBarHeight),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              // hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    kH40sizedBox,
                    CircleAvatar(
                      radius: kLoginLogoContainerRadius,
                      backgroundColor: cPrimaryColor,
                      child: Text(ksCRG, style: h1TextStyle(cWhiteColor)),
                    ),
                    kH28sizedBox,
                    Text(ksLogin.tr, style: titleTextStyle(cMainBlackColor)),
                    kH40sizedBox,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomRequiredText(text: ksEmail.tr),
                    ),
                    kH8sizedBox,
                    CustomTextField(
                      label: ksTypeEmail.tr,
                      textEditingController: _homeController.loginEmailTextEditingController,
                      inputAction: TextInputAction.next,
                      inputType: TextInputType.emailAddress,
                      onChanged: (v) {
                        _homeController.checkCanLogin();
                      },
                    ),
                    kH8sizedBox,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: CustomRequiredText(text: ksPassword.tr),
                    ),
                    kH8sizedBox,
                    CustomTextField(
                      label: ksTypePassword.tr,
                      textEditingController: _homeController.loginPasswordTextEditingController,
                      onChanged: (v) {
                        _homeController.checkCanLogin();
                      },
                    ),
                  ],
                ),
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                children: [
                  const Expanded(child: kH28sizedBox),
                  CustomButton(
                      label: ksLogin.tr,
                      onPressed: _homeController.canLogin.value
                          ? () {
                              _globalController.selectedBottomIndex.value = 0;
                              Get.offAll(() => MainScreen());
                            }
                          : null),
                  kH40sizedBox,
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
