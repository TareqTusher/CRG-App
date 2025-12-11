import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_information.dart';
import 'package:flutter/material.dart';

class ActionSection extends StatelessWidget {
  const ActionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonInformation(
                  title: Strings.action,
                  subtitle: Strings.applicationRemarks,
                  description:
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book",
                );
  }
}