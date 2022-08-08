import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/home/widgets/property_list_container.dart';
import 'package:crg_flutter_app/home/widgets/service_request_list_container.dart';
import 'package:crg_flutter_app/rent/controller/rent_controller.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

class RentWidget extends StatelessWidget {
  RentWidget({Key? key}) : super(key: key);

  final RentController _rentController = Get.find<RentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          hasBackButton: false,
          title: ksRentList,
          action: [
            CustomButton(
              label: CRGIcons.plus,
              onPressed: () {},
            )
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [],
      ),
    );
  }
}
