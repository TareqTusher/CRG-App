import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/service_request/common/service_request_details_mock_data.dart';
import 'package:crg_flutter_app/features/service_request/common/service_request_details_model.dart';
import 'package:flutter/material.dart';

class ServiceInfoSection extends StatefulWidget {
  const ServiceInfoSection({super.key});

  @override
  State<ServiceInfoSection> createState() => _ServiceInfoSectionState();
}

class _ServiceInfoSectionState extends State<ServiceInfoSection> {
  ServiceRequestDetailsModel? serviceRequestDetailsModel;
  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await ServiceDetailsClass().fetchData();
    setState(() {
      serviceRequestDetailsModel = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(10)

      ),
      child: Column(
        children: [
          CommonRowInfo(label: "User Name", value: serviceRequestDetailsModel?.userName ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Property Name", value: serviceRequestDetailsModel?.propertyName ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Creating Time", value: serviceRequestDetailsModel?.creatingTime ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Updating Time", value: serviceRequestDetailsModel?.updatingTime ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Leased Id", value: serviceRequestDetailsModel?.leasedId.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Active", value: serviceRequestDetailsModel?.active ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Status", value: serviceRequestDetailsModel?.status ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "Cost", value: serviceRequestDetailsModel?.cost.toString() ?? "N/A"),
          SizedBox(height: 12),
          CommonRowInfo(label: "User Pay", value: serviceRequestDetailsModel?.userPay ?? "N/A"),
          SizedBox(height: 12),
        ],
      ),
    );
  }
}
