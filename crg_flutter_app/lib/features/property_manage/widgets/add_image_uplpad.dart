import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:crg_flutter_app/features/property_manage/providers/upload_image/upload_image_notifier.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddUploadImage extends ConsumerWidget {
  const AddUploadImage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uploadState = ref.watch(uploadImageProvider);
    final uploadNotifier = ref.read(uploadImageProvider.notifier);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.circular(8)),
            child: InkWell(
              onTap: uploadNotifier.pickImages,
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(radius: Radius.circular(8), color: AppColors.primaryColor, dashPattern: [6, 3]),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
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
            ),
          ),
          if (uploadState.selectedImages.isNotEmpty)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.grey3Color),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(Strings.uploadImage, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),
                  const SizedBox(height: 15),
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: List.generate(uploadState.selectedImages.length, (index) {
                      final file = uploadState.selectedImages[index];
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: FileImage(file), fit: BoxFit.cover,
                                
                                ),
                            ),
                          ),
                          Positioned(
                            top: -8,
                            right: -8,
                            child: InkWell(
                              onTap: () => uploadNotifier.removeImage(index),
                              child: Container(
                                height: 16,
                                width: 16,
                                decoration: BoxDecoration(color: AppColors.redColor, borderRadius: BorderRadius.circular(4)),
                                padding: const EdgeInsets.all(4),
                                child: const Icon(Icons.close, color: AppColors.whiteColor, size: 8),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),

          Constants.h16sizedBox,
          Text("${Strings.previouslyAddedImage} (2)", style: Styles().largeBodyTextMedium(AppColors.mainBlackColor)),
        ],
      ),
    );
  }
}
