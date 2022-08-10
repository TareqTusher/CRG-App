import 'package:crg_flutter_app/application_manage/controller/application_manage_controller.dart';
import 'package:crg_flutter_app/common/controllers/global_controller.dart';
import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class BinderController implements Bindings {
  @override
  void dependencies() {
    Get.put(GlobalController(), permanent: true);
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<RentController>(() => RentController(), fenix: true);
    Get.lazyPut<ApplicationManageController>(() => ApplicationManageController(), fenix: true);
  }
}
