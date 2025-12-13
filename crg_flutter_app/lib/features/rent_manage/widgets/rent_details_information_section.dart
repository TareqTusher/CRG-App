import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/rent_manage/rent_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RentManageDetailsInformationSection extends ConsumerWidget {
  const RentManageDetailsInformationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rentManageState = ref.watch(rentManageProvider);
    final rentManageDetails = rentManageState.rentDetailsModel;
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Constants.h16sizedBox,

          CommonRowInfo(label: "User Name", value: rentManageDetails?.userName ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "LeasedId", value: rentManageDetails?.leasedId.toString() ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Total Amount", value: rentManageDetails?.totalAmount.toString() ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Due Amount", value: rentManageDetails?.dueAmount.toString() ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Late ", value: rentManageDetails?.late ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Status ", value: rentManageDetails?.status ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Payment Consideration ", value: rentManageDetails?.paymentConsideration ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Payment Date ", value: rentManageDetails?.paymentDate.toString() ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Payment Month ", value: rentManageDetails?.paymentMonth ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Payment For ", value: rentManageDetails?.paymentFor ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Creating Time ", value: rentManageDetails?.creatingTime ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Updating Time ", value: rentManageDetails?.updatingTime ?? "N/A"),
          Constants.h12sizedBox,
        ],
      ),
    );
  }
}
