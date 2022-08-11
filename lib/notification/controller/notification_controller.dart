import 'package:crg_flutter_app/utils/constants/imports.dart';

class NotificationController extends GetxController {
  final RxInt selectedNotificationIndex = RxInt(0); //* info:: for 0 => To Me notifications, for 1 => From Me notifications
}
