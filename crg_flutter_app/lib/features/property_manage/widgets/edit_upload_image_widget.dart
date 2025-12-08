import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class UploadImageWidget extends StatefulWidget {
  const UploadImageWidget({super.key});

  @override
  State<UploadImageWidget> createState() => _UploadImageWidgetState();
}

class _UploadImageWidgetState extends State<UploadImageWidget> {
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

          Text("${Strings.previouslyAddedImage} (${propertiesImages.length})", style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),

          Constants.h16sizedBox,
          // MasonryGridView.count(
          //   shrinkWrap: true,
          //   physics: NeverScrollableScrollPhysics(),
          //   crossAxisCount: 4,
          //   mainAxisSpacing: 4,
          //   crossAxisSpacing: 4,
          //   itemBuilder: (context, index) {
          //     return Tile(index: index, extent: (index % 5 + 1) * 100);
          //   },
          // ),

          // MasonryGridView.custom(
          //   shrinkWrap: true,
          //   physics: NeverScrollableScrollPhysics(),
          //   gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
          //     crossAxisCount: 2,
          //     // mainAxisSpacing: 8,
          //     // crossAxisSpacing: 8,
          //     // pattern: [WovenGridTile(1), WovenGridTile(0.7, crossAxisRatio: 1)],
          //   ),
          //   childrenDelegate: SliverChildBuilderDelegate(
          //     (context, index) => Stack(
          //       children: [
          //         ClipRRect(
          //           borderRadius: BorderRadius.circular(8),
          //           child: Image.asset(propertiesImages[index], fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          //         ),
          //         Positioned(
          //           top: 8,
          //           right: 8,
          //           child: InkWell(
          //             onTap: () {
          //               removeImage(index);
          //             },
          //             child: Container(
          //               width: 16,
          //               height: 16,
          //               decoration: BoxDecoration(color: AppColors.redColor, borderRadius: BorderRadius.circular(4)),
          //               child: Icon(Icons.close, color: AppColors.whiteColor, size: 8),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //     childCount: propertiesImages.length,
          //   ),
          // ),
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
