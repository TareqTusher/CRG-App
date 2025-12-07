import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_title_and_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ApplicationRequestSection extends StatelessWidget {
  const ApplicationRequestSection({super.key});

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

    return Column(
      children: [
        CommonTitleSection(title: "Application Request", iconText: "See all", onTap: () {}),
        Constants.h16sizedBox,
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 5,
          itemBuilder: (BuildContext context, index) {
            return CustomContainer(title: 'Light Repairing', subTitle: formattedDate, images: 'assets/images/house2.jpg', onTap: () {  },);
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 12);
          },
        ),
      ],
    );
  }
}
