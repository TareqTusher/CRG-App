import 'package:crg_flutter_app/config/theme/colors.dart';
import 'package:crg_flutter_app/core/constants/strings.dart';
import 'package:crg_flutter_app/features/auth/screens/home_page.dart';
import 'package:crg_flutter_app/features/rent/screen/rent_screen.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, this.selectedIndex = 0});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final items = [
      BottomNavItemData(title: Strings.home, icon: Icons.home),
      BottomNavItemData(title: Strings.rent, icon: Icons.recent_actors),
      BottomNavItemData(title: Strings.application, icon: Icons.settings_applications),
      BottomNavItemData(title: Strings.notification, icon: Icons.notification_add),
      BottomNavItemData(title: Strings.more, icon: Icons.more),
    ];

    return Container(
      color: AppColors.whiteColor,
      height: 70,
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Expanded(
            // Use Expanded to divide width equally
            child: Container(
              height: 66,
              decoration: BoxDecoration(
                border: selectedIndex == index ? Border(top: BorderSide(color: AppColors.whiteColor, width: 2)) : null,
              ),
              child: BottomNavbarItem(
                itemCount: items.length,
                isClicked: selectedIndex == index,
                title: item.title,
                icon: item.icon,
                onPressed: () async {
                  if (index == 0) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                  } else if (index == 1) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => RentScreen()));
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
  final IconData icon;

  BottomNavItemData({required this.title, required this.icon});
}

class BottomNavbarItem extends StatelessWidget {
  const BottomNavbarItem({super.key, required this.isClicked, required this.title, required this.icon, required this.onPressed, required this.itemCount});

  final bool isClicked;
  final String title;
  final IconData icon;
  final VoidCallback? onPressed;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isClicked ? AppColors.primaryColor : AppColors.grey1Color, size: 24),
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
