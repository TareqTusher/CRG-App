import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/input_container.dart';
import 'package:crg_flutter_app/core/widgets/utils/title.dart';
import 'package:flutter/material.dart';

class CreateNewNotificationPage extends StatelessWidget {
  const CreateNewNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(title: Strings.createNewNotificationPage, onBack: () {}, leftBackButton: () => router.push(Routes.notificationManage)),
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTitle(titleText: Strings.title),
                Constants.h8sizedBox,
                InputContainer(labelText: Strings.selectUser, icons: CRGIcon1.expandLess),
                Constants.h16sizedBox,
                CommonTitle(titleText: Strings.title),
                Constants.h8sizedBox,
                CustomTextField(hintText: Strings.writeTitle),
                Constants.h16sizedBox,
                CommonTitle(titleText: Strings.description),
                Constants.h8sizedBox,
                CustomTextField(hintText: Strings.writeHere, lines: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
