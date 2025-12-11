import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/theme/colors.dart';
import 'package:crg_flutter_app/core/theme/styles.dart';
import 'package:flutter/material.dart';

class CommonInformation extends StatefulWidget {
  const CommonInformation({super.key, required this.title, this.list1, this.subtitle, this.description});

  final String title;
  final String? description;
  final String? subtitle;
  final List<Widget>? list1;

  @override
  State<CommonInformation> createState() => _CommonInformationState();
}

class _CommonInformationState extends State<CommonInformation> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Container(
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: !isExpanded ? BorderRadius.circular(10) : BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),

              border: isExpanded ? Border.all(color: AppColors.grey3Color, width: 1) : null,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.title, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),
                    isExpanded
                        ? Icon(Icons.expand_more, size: 22, color: AppColors.grey1Color)
                        : Icon(Icons.expand_less, size: 22, color: AppColors.grey1Color),
                  ],
                ),
              ),
            ),
          ),
        ),

        isExpanded
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,

                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: widget.list1 != null
                        ? Column(children: widget.list1!)
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.subtitle!, style: Styles().smallBodyTextRegular(AppColors.mainBlackColor)),

                              Constants.h8sizedBox,
                              Container(
                                //: EdgeInsets.all(12),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppColors.grey3Color),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text(widget.description!, style: Styles().caption1TextRegular(AppColors.grey1Color).copyWith(height: 1.4)),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }
}
