import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/common_information.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ServiceRequestListPage extends StatelessWidget {
  const ServiceRequestListPage({super.key});

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            onBack: () {
             router.push(Routes.propertyDetails);
            },
            title: Strings.serviceRequestList,
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: CustomContainer(
                        title: "Electricity Problem",
                        subTitle: formattedDate,
                        images: "assets/images/house2.jpg",
                        onTap: () => router.push(Routes.serviceRequestDetails),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
