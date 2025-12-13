import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/lease_manage/widgets/payment_note_section.dart';
import 'package:crg_flutter_app/features/rent_manage/widgets/rent_details_information_section.dart';
import 'package:flutter/material.dart';

class RentManageDetailsPage extends StatelessWidget {
  const RentManageDetailsPage({super.key, this.contentText});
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
            leftBackButton: () => router.push(Routes.rentList),
            title: Strings.rentDetails,
            action: [
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: IconButton(
                  onPressed: () => router.push(Routes.rentEdiDetails),
                  icon: Icon(CRGIcon1.edit, color: AppColors.grey1Color),
                ),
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
                CustomContainer(title: "Shohag Noor", images: "assets/images/house2.jpg", onTap: () => router.push(Routes.rentDetails)),

                Constants.h12sizedBox,
                RentManageDetailsInformationSection(),
                Constants.h16sizedBox,
                PaymentNoteSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
