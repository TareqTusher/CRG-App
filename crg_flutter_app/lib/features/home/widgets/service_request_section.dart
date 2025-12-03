import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_title_and_button.dart';
import 'package:crg_flutter_app/features/home/widgets/service_request_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ServiceRequestSection extends StatelessWidget {
  const ServiceRequestSection({super.key});

  @override
  Widget build(BuildContext context) {
        String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

    return Column(
      children: [
        CommonTitleSection(title: "Service Request", iconText: "See all", onTap: () {}),
                Constants.h16sizedBox,
                SizedBox(
                  height: 120,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return ServiceRequestWidget(title: "Electricity Problem", dateTime: formattedDate);
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(width: 20);
                    },
                  ),
                )
      ],
    );
  }
}