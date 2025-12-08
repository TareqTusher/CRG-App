import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class AddUploadImage extends StatefulWidget {
  const AddUploadImage({super.key});

  @override
  State<AddUploadImage> createState() => _AddUploadImageState();
}

class _AddUploadImageState extends State<AddUploadImage> {
  List<String> propertiesImages = ["assets/images/house2.jpg", "assets/images/house2.jpg", "assets/images/house2.jpg", "assets/images/house2.jpg"];
  void removeImage(int index) {
    setState(() {
      propertiesImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Constants.h8sizedBox,

          DottedBorder(
            options: RoundedRectDottedBorderOptions(radius: Radius.circular(8), color: AppColors.primaryColor),

            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12),
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.lightColor, borderRadius: BorderRadius.circular(8)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CRGIcon1.gallery, size: 40, color: AppColors.grey1Color),
                  Constants.h8sizedBox,
                  Text(Strings.uploadFiles, style: Styles().smallBodyTextRegular(AppColors.grey1Color)),
                  Constants.h8sizedBox,
                  Text(
                    Strings.browse,
                    style: Styles()
                        .smallBodyTextRegular(AppColors.primaryColor)
                        .copyWith(decoration: TextDecoration.underline, decorationColor: AppColors.primaryColor),
                  ),
                ],
              ),
            ),
          ),
          Constants.h16sizedBox,

          Container(
            height: 110,
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Column(children: []),
          ),

          Text("${Strings.previouslyAddedImage} (${propertiesImages.length})", style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),

          Constants.h16sizedBox,
        ],
      ),
    );
  }
}

class Tile extends StatelessWidget {
  const Tile({Key? key, required this.index, this.extent, this.backgroundColor, this.bottomSpace}) : super(key: key);

  final int index;
  final double? extent;
  final double? bottomSpace;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final child = Container(
      color: backgroundColor ?? Colors.amber,
      height: extent,
      child: Center(
        child: CircleAvatar(
          minRadius: 20,
          maxRadius: 20,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          child: Text('$index', style: const TextStyle(fontSize: 20)),
        ),
      ),
    );

    if (bottomSpace == null) {
      return child;
    }

    return Column(
      children: [
        Expanded(child: child),
        Container(height: bottomSpace, color: Colors.green),
      ],
    );
  }
}
