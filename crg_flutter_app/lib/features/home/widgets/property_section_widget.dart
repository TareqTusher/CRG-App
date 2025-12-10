import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_card.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_title_and_button.dart';
import 'package:flutter/material.dart';

class PropertySectionWidget extends StatelessWidget {
  const PropertySectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
         CommonTitleSection(title: "Property", iconText: "See All", onTap: () {

          router.push(Routes.propertyManage);
         }),

                Constants.h16sizedBox,
                SizedBox(
                  height: 234,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return CommonCard(title: "Property house of Huston", totalSize: 2500, totalBeds: 3, amount: 1200);
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 20);
                    },
                  ),
                ),
      ],
    );
  }
}