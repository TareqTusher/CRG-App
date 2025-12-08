import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/router.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/add_image_uplpad.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/add_rental_widget.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_property_widget.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_rental_widget.dart';
import 'package:crg_flutter_app/features/property_manage/widgets/edit_upload_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_breadcrumb/flutter_breadcrumb.dart';

class AddProperty extends StatefulWidget {
  const AddProperty({Key? key}) : super(key: key);

  @override
  State<AddProperty> createState() => _AddPropertyState();
}

class _AddPropertyState extends State<AddProperty> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(Constants.appBarSize),
          child: CustomAppBar(
            backgroundColor: AppColors.grey2Color,
            onBack: () {
              router.push("/propertyDetails");
            },
            title: Text(Strings.addProperty),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BreadCrumb(
                  items: <BreadCrumbItem>[
                    BreadCrumbItem(
                      content: Text(
                        'Property',
                        style: TextStyle(color: AppColors.primaryColor, fontSize: 16, fontWeight: currentIndex == 0 ? FontWeight.w600 : FontWeight.w400),
                      ),
                      onTap: () {
                        setState(() {
                          currentIndex = 0;
                        });
                      },
                    ),
                    BreadCrumbItem(
                      content: Text(
                        'Rental',
                        style: TextStyle(
                          color: currentIndex == 1 || currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color,
                          fontSize: 16,
                          fontWeight: currentIndex == 1 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          currentIndex = 1;
                        });
                      },
                    ),
                    BreadCrumbItem(
                      content: Text(
                        'Upload Image',
                        style: TextStyle(
                          color: currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color,
                          fontSize: 16,
                          fontWeight: currentIndex == 2 ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          currentIndex = 2;
                        });
                      },
                    ),
                  ],
                  divider: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.chevron_right, size: 20, color: currentIndex == 1 || currentIndex == 2 ? AppColors.primaryColor : AppColors.grey1Color),
                  ),
                ),
                Constants.h30sizedBox,

                if (currentIndex == 0) PropertyWidget(),
                if (currentIndex == 1) AddRental(),
                if (currentIndex == 2) AddUploadImage(),
              ],
            ),
          ),
        ),
        bottomSheet: Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: SizedBox(
            height: 48,
            width: 190,
            child: CustomElevatedButton(onPressed: () {}, buttonText: Strings.next),
          ),
        ),
      ),
    );
  }
}
