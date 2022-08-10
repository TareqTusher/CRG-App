import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/home/widgets/property_list_container.dart';
import 'package:crg_flutter_app/home/widgets/service_request_list_container.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class Login extends StatelessWidget {
  Login({Key? key}) : super(key: key);

  final HomeController _homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    heightWidthKeyboardValue(context);
    return Scaffold(
      body: SizedBox(
        width: width,
        height: height,
        child: Padding(
          padding: EdgeInsets.only(top: MediaQuery.of(context).viewPadding.top),
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: kLoginLogoContainerRadius,
                        backgroundColor: cPrimaryColor,
                        child: Text(ksCRG, style: h1TextStyle(cWhiteColor)),
                      ),
                      kH28sizedBox,
                      Text(ksLogin, style: titleTextStyle(cMainBlackColor)),
                      kH40sizedBox,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(ksEmail, style: subTitleTextStyle(cMainBlackColor)),
                      ),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksEmail,
                        textEditingController: _homeController.loginEmailTextEditingController,
                        inputAction: TextInputAction.next,
                      ),
                      kH8sizedBox,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(ksPassword, style: subTitleTextStyle(cMainBlackColor)),
                      ),
                      kH8sizedBox,
                      CustomTextField(
                        label: ksTypePassword,
                        textEditingController: _homeController.loginPasswordTextEditingController,
                      ),
                      kH28sizedBox,
                      CustomButton(label: ksLogin, onPressed: () {}),
                      kH40sizedBox,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
