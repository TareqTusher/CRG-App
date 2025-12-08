import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_container.dart';
import 'package:crg_flutter_app/features/property_manage/mock_data/property_manage_mock_data.dart';
import 'package:crg_flutter_app/model/property_manage_model.dart';
import 'package:flutter/material.dart';

class PropertyManagePage extends StatefulWidget {
  const PropertyManagePage({super.key});

  @override
  State<PropertyManagePage> createState() => _PropertyManagePageState();
}

class _PropertyManagePageState extends State<PropertyManagePage> {
  List<PropertyManageModel> propertyManage = [];

  Future<void> data() async {
    final dataList = await MockData().fetchMockUser();
    setState(() {
      propertyManage.addAll(dataList);
    });
  }

  @override
  void initState() {
    super.initState();
    data();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: CustomAppBar(
              isCenterTitle: true,
              title: Strings.propertyManage,
              action: [
                InkWell(
                  onTap: () {
                    router.push("/addProperty");
                  },
                  child: Icon(CRGIcon1.add, size: 20, color: AppColors.grey1Color),
                ),
              ],
              onBack: () {},
            ),
          ),
        ),

        body: ListView.separated(
          itemCount: propertyManage.length,
          padding: EdgeInsets.all(8),
          itemBuilder: (context, index) {
            final property = propertyManage[index];
            return CustomContainer(
              onTap: () => router.push("/propertyDetails"),
              title: property.name.toString(),
              subTitle: property.address.toString(),
              status: property.status,
              images: 'assets/images/house2.jpg',
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(height: 12);
          },
        ),
      ),
    );
  }
}
