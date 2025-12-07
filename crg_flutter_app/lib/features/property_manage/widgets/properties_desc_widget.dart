import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:flutter/material.dart';

class PropertiesDescWidget extends StatelessWidget {
  const PropertiesDescWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
Text(Strings.propertyDesc, style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),
                  Container(
                    padding: EdgeInsets.all(16),
                    height: 158,
                    width: double.infinity,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.whiteColor),
                    child: Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged",
                    ),
                  )

      ],
    );
  }
}
