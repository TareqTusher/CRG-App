import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_information.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/personal_information_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CurrentEmploymentInformationSection extends ConsumerWidget {
  const CurrentEmploymentInformationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final personalInfoState = ref.watch(personalInformationProvider);
    final currentResidence = personalInfoState.personalInformationModel?.currentEmploymentInformation;
    return CommonInformation(
      title: Strings.currentEmployee,
      list1: [
        CommonRowInfo(label: "Current Employer", value: currentResidence?.currentEmployer ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Position", value: currentResidence?.position ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Telephone", value: currentResidence?.telephone ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Supervisor's Name", value: currentResidence?.supervisorName ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Salary per Month", value: currentResidence?.salaryPerMonth.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Date of Hire", value: currentResidence?.dateOfHire.toString() ?? "N/A"),

        Constants.h12sizedBox,
      ],
    );
  }
}
