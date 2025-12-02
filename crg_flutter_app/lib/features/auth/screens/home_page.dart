import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/config/theme/styles.dart';
import 'package:crg_flutter_app/core/constants/bottom_nav_bar.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.grey2Color,
        body: SingleChildScrollView(
          child: Column(children: [Text(Strings.welcome, style: Styles().h1SemiBold(AppColors.mainBlackColor))]),
        ),
        bottomNavigationBar: CustomBottomNavBar(
          selectedIndex: 0,
        ),
      ),
      
    );
  }
}
