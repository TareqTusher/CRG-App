import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_row_info.dart';
import 'package:crg_flutter_app/features/property_manage/providers/leased_manage/leased_manage_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RentDetailsInformatinSection extends ConsumerWidget {
  const RentDetailsInformatinSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final leasedManageState = ref.watch(leaseManageProvider);
    final applicationDetails =leasedManageState.leasedDetailsModel?.applicationDetails;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
              color: Colors.white,

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      
      
      Constants.h16sizedBox,
      
       CommonRowInfo(label: "First Name", value: applicationDetails?.firstName ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Last Name", value: applicationDetails?.lastName ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Email", value: applicationDetails?.email ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Phone Number", value: applicationDetails?.phoneNumber ?? "N/A"),
          Constants.h12sizedBox,
       CommonRowInfo(label: "Social Secuirty Number ", value: applicationDetails?.socialSecurityNumber ?? "N/A"),
          Constants.h12sizedBox,
          CommonRowInfo(label: "Driving Licence ", value: applicationDetails?.drivingLicence ?? "N/A"),
      
          Constants.h12sizedBox,
         CommonRowInfo(label: " Date of Birth", value: applicationDetails?.dateOfBirth.toString() ?? "N/A"),
      
          Constants.h12sizedBox,
           CommonRowInfo(label: "Expected Moving Data", value: applicationDetails?.expectedMovingDate.toString() ?? "N/A"),
                   Constants.h12sizedBox,
           CommonRowInfo(label: "Property Name", value: applicationDetails?.propertyName ?? "N/A"),
           
        ],
      ),
    ) ;
   
                
        
    
  }
}