import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/core/widgets/utils/title.dart';
import 'package:crg_flutter_app/features/property_manage/providers/leased_manage/leased_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LeasedAgreementsSection extends ConsumerWidget {
  const LeasedAgreementsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final leasedManageState = ref.watch(leaseManageProvider);
    final leaseAgreementInfo =leasedManageState.leasedDetailsModel?.leaseAgreementInfo;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
CommonTitle( titleText: Strings.leaseAgreementInfo,),

Constants.h16sizedBox,

     CommonRowInfo(label: "User Name", value: leaseAgreementInfo?.userName ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Property Name", value: leaseAgreementInfo?.propertyName ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Creating Time ", value: leaseAgreementInfo?.creatingTime ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Updating Time", value: leaseAgreementInfo?.updatingTime ?? "N/A"),
        Constants.h12sizedBox,
 CommonRowInfo(label: "Application Id ", value: leaseAgreementInfo?.applicationId ?? "N/A"),
        Constants.h12sizedBox,
        CommonRowInfo(label: "Active ", value: leaseAgreementInfo?.active ?? "N/A"),

        Constants.h12sizedBox,
       CommonRowInfo(label: " Rent From", value: leaseAgreementInfo?.rentFrom.toString() ?? "N/A"),

        Constants.h12sizedBox,
         CommonRowInfo(label: "Rent To", value: leaseAgreementInfo?.rentTo.toString() ?? "N/A"),
                 Constants.h12sizedBox,
         CommonRowInfo(label: "Payment Deadline", value: leaseAgreementInfo?.paymentDeadline ?? "N/A"),
                 Constants.h12sizedBox,
         CommonRowInfo(label: " Rent Amount", value: leaseAgreementInfo?.rentAmount.toString() ?? "N/A"),
                 Constants.h12sizedBox,
         CommonRowInfo(label: "Depost Amount", value: leaseAgreementInfo?.depositAmount.toString() ?? "N/A"),
                 Constants.h12sizedBox,
         CommonRowInfo(label: "Late fee Amount ", value: leaseAgreementInfo?.lateFeeAmount.toString() ?? "N/A")
      ],
    ) ;
   
                
        
    
  }
}
























