import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_information.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/application_manage/personal_information_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PreviousEmploymentInformationSection extends ConsumerWidget {
  const PreviousEmploymentInformationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final personalInfoState = ref.watch(personalInformationProvider);
    final previousEmployment = personalInfoState.personalInformationModel?.previousEmploymentInformation;
    return CommonInformation(
      title: Strings.currentEmployee,
      list1: [
        CommonRowInfo(label: "Previous Employer", value: previousEmployment?.previousEmployer ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Position", value: previousEmployment?.position ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Telephone", value: previousEmployment?.telephone ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Supervisor's Name", value: previousEmployment?.supervisorName ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Salary per Month", value: previousEmployment?.salaryPerMonth.toString() ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Starting date", value: previousEmployment?.startingDate.toString() ?? "N/A"),

        Constants.h12sizedBox,
        CommonRowInfo(label: "Ending date", value: previousEmployment?.endingDate.toString() ?? "N/A"),

        Constants.h12sizedBox,
      ],
    );
  }
}
