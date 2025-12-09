import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/title.dart';
import 'package:flutter/material.dart';

class ServiceRequestDetailsSection extends StatelessWidget {
  const ServiceRequestDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.whiteColor),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonTitle(titleText: Strings.title),
                      Constants.h8sizedBox,
                      Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry"),
                      Constants.h12sizedBox,
                      CommonTitle(titleText: Strings.description),
                      Constants.h8sizedBox,
                      Text(
                        "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book",
                      ),
                      Constants.h12sizedBox,
                      CommonTitle(titleText: Strings.note),
                      Constants.h8sizedBox,
                      Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry"),
                    ],
                  ),
                );
  }
}