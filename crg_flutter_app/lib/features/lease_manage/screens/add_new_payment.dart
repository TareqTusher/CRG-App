import 'package:crg_flutter_app/core/constants/constants.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/icon/crg_icon1.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_app_bar.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_elevated_button.dart';
import 'package:crg_flutter_app/core/widgets/utils/custom_text_field.dart';
import 'package:crg_flutter_app/core/widgets/utils/input_container.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_field_title.dart';
import 'package:crg_flutter_app/core/widgets/utils/text_filed_row.dart';
import 'package:flutter/material.dart';

class AddNewPayment extends StatelessWidget {
  const AddNewPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(

        appBar: PreferredSize(preferredSize: Size.fromHeight(Constants.appBarSize), child: CustomAppBar(onBack: (){},
        
        title: Strings.addNewPayment,
        )),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

               
                
                
                 
                                  Constants.h16sizedBox,


TextFiledRow(title1: "Payment Amount", title2: "Payment Data", hintText1: "\$1000", hintText2: "\$10"),
                                  Constants.h16sizedBox,
                                    TextFieldTitle(text: "Payment For",required: "*",),
                Constants.h8sizedBox,
                InputContainer(
                  height: 56,
                  labelText: "Select Property",icons: CRGIcon1.expandLess,),
                          Constants.h16sizedBox,
                                 
                                
                                                                     TextFieldTitle(text: "Payment Note",required: "*",),
                                                                     Constants.h8sizedBox,
CustomTextField(hintText: Strings.writeHere,lines: 5,)
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(padding: EdgeInsets.all(20),
        child: CustomElevatedButton(
          
          buttonHeight: 48,
          buttonWidth: 120,
          onPressed: (){},
        
        buttonText: Strings.saveChange,),
        ),
      ));
  }
}