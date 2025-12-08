import 'package:crg_flutter_app/core/constants/app_route_cons.dart';
import 'package:crg_flutter_app/features/auth/view/screens/login_page.dart';
import 'package:crg_flutter_app/features/home/screens/home_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/add_property_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/edit_details_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/property_details_page.dart';
import 'package:crg_flutter_app/features/property_manage/screens/property_manage_page.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: "/",
      name: AppRouteConst.loginPage,
      pageBuilder: (context, state) => MaterialPage(child: LoginPage()),
    ),

    GoRoute(
      path: "/homePage",

      name: AppRouteConst.homePage,
      pageBuilder: (context, state) => MaterialPage(child: HomePage()),
    ),

    GoRoute(
      path: "/propertyDetails",

      name: AppRouteConst.propertyDetails,
      pageBuilder: (context, state) => MaterialPage(child: PropertyDetailsPage()),
    ),

    GoRoute(
      path: "/propertyManage",

      name: AppRouteConst.propertyManage,
      pageBuilder: (context, state) => MaterialPage(child: PropertyManagePage()),
    ),
    GoRoute(
      path: "/editDetails",

      name: AppRouteConst.editDetails,
      pageBuilder: (context, state) => MaterialPage(child: PropertyEditDetailsPage()),
    ),

     GoRoute(
      path: "/addProperty",

      name: AppRouteConst.addProperty,
      pageBuilder: (context, state) => MaterialPage(child: AddPropertyPage()),
    ),
    // GoRoute(
    //   path: "/uploadImage",

    //   name: AppRouteConst.uploadImages,
    //   pageBuilder: (context, state) => MaterialPage(child: UploadImageScreen()),
    // ),
  ],
);
