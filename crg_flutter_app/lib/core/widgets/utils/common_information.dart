import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:flutter/material.dart';

class CommonInformation extends StatefulWidget {
  const CommonInformation({
    super.key,
    required this.title,
    this.qCity,
    this.aCity,
    this.qAddressOrEmployee,
    this.aAddressOrEmployee,
    this.qPosition,
    this.aPosition,
    this.qState,
    this.aState,
    this.qZip,
    this.aZip,
    this.qLandlord,
    this.aLandlord,
    this.qLandlordPhn,
    this.aLandlordPhn,
    this.qLandlordCity,
    this.aLandlordCity,
    this.qLandlordState,
    this.aLandlordState,
    this.qLandlordZip,
    this.aLandlordZip,
    this.qVocating,
    this.aVocating,
    this.qHaveVocate,
    this.aHaveVocate,
    this.qLegalNotice,
    this.aLegalNotice,
    this.qCurrentResidence,
    this.aCurrentResidence,
    this.qMoveData,
    this.aMoveData,
    this.qMoveOutData,
    this.aMoveOutData,
    this.qMonthlyDate,
    this.aMonthlyDate,
    this.qSupervisorName,
    this.aSupervisorName,
  });
  final String title;
  final String? qAddressOrEmployee;
  final String? aAddressOrEmployee;
  final String? qCity;
  final String? aCity;
  final String? qPosition;
  final String? aPosition;
  final String? qState;
  final String? aState;
  final String? qZip;
  final String? aZip;
  final String? qLandlord;
  final String? aLandlord;
  final String? qLandlordPhn;
  final String? aLandlordPhn;
  final String? qLandlordCity;
  final String? aLandlordCity;
  final String? qLandlordState;
  final String? aLandlordState;
  final String? qLandlordZip;
  final String? aLandlordZip;
  final String? qVocating;
  final String? aVocating;
  final String? qHaveVocate;
  final String? aHaveVocate;
  final String? qLegalNotice;
  final String? aLegalNotice;
  final String? qCurrentResidence;
  final String? aCurrentResidence;
  final String? qMoveData;
  final String? aMoveData;
  final String? qMoveOutData;
  final String? aMoveOutData;
  final String? qMonthlyDate;
  final String? aMonthlyDate;
  final String? qSupervisorName;
  final String? aSupervisorName;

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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.title, style: Styles().smallBodyTextSemibold(AppColors.mainBlackColor)),
                  InkWell(
                    onTap: () {
                      setState(() {});
                      isExpanded = !isExpanded;
                    },

                    child: isExpanded
                        ? Icon(Icons.expand_more, size: 22, color: AppColors.grey1Color)
                        : Icon(Icons.expand_less, size: 22, color: AppColors.grey1Color),
                  ),
                ],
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
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          
                           children: [
                          
                          Text(widget.qMoveData ?? ""), Text(widget.aMoveData ?? ""),
                          
                          
                          ]),

                           Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          
                           children: [
                          
                          Text(widget.qMoveData ?? ""), Text(widget.aMoveData ?? ""),
                          
                          
                          ]),
                           Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          
                           children: [
                          
                          Text(widget.qMoveData ?? ""), Text(widget.aMoveData ?? ""),
                          
                          
                          ]),
                          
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
