import 'package:crg_flutter_app/home/controller/home_controller.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class BinderController implements Bindings {
  @override
  void dependencies() {
    //* info:: home screen controller
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<RentController>(() => RentController(), fenix: true);
  }
}
