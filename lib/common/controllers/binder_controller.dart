import 'package:crg_flutter_app/application_manage/controller/application_manage_controller.dart';
import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/lease_manage/controller/leased_agreement_controller.dart';
import 'package:crg_flutter_app/notification/controller/notification_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';

class BinderController implements Bindings {
  @override
  void dependencies() {
    Get.put(GlobalController(), permanent: true);
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<RentController>(() => RentController(), fenix: true);
    Get.lazyPut<LeaseManageController>(() => LeaseManageController(), fenix: true);
    Get.lazyPut<ApplicationManageController>(() => ApplicationManageController(), fenix: true);
    Get.lazyPut<NotificationController>(() => NotificationController(), fenix: true);
  }
}
