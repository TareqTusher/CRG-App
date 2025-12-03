import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/core/constants/urls.dart';
import 'package:crg_flutter_app/features/home/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, this.selectedIndex = 0});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final items = [
      BottomNavItemData(title: Strings.home, icon: SvgUrls.home_filled),
      BottomNavItemData(title: Strings.rent, icon: SvgUrls.rent),
      BottomNavItemData(title: Strings.application, icon: SvgUrls.application),
      BottomNavItemData(title: Strings.notification, icon: SvgUrls.notifications),
      BottomNavItemData(title: Strings.more, icon: 'assets/svg/more.svg'),
    ];

    return Container(
      color: AppColors.whiteColor,
      height: 70,
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Expanded(
            child: Container(
              height: 66,
              decoration: BoxDecoration(
                border: selectedIndex == index ? Border(top: BorderSide(color: AppColors.whiteColor, width: 2)) : null,
              ),
              child: BottomNavbarItem(
                itemCount: items.length,
                isClicked: selectedIndex == index,
                title: item.title,
                img: item.icon,
                onPressed: () async {
                  if (index == 0) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  } else if (index == 1) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  } else if (index == 2) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  } else if (index == 3) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  } else {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  }
                },
              ),
            ),
          );
        }),
      ),
    );
  }
}

class BottomNavItemData {
  final String title;
  final String icon;

  BottomNavItemData({required this.title, required this.icon});
}

class BottomNavbarItem extends StatelessWidget {
  const BottomNavbarItem({super.key, required this.isClicked, required this.title, required this.onPressed, required this.itemCount, required this.img});

  final bool isClicked;
  final String title;

  final VoidCallback? onPressed;
  final int itemCount;
  final String img;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            img,
            height: 24,
            width: 24,
            colorFilter: isClicked ? ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn) : ColorFilter.mode(AppColors.grey1Color, BlendMode.srcIn),
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: isClicked ? AppColors.primaryColor : AppColors.grey1Color,
              fontWeight: isClicked ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
