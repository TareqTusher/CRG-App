import 'package:crg_flutter_app/application_manage/application_manage_imports.dart';
import 'package:crg_flutter_app/common/common_imports.dart';

class ApplicantMoreDetails extends StatelessWidget {
  ApplicantMoreDetails({Key? key, required this.title}) : super(key: key);

  final ApplicationManageController _applicationManageController = Get.find<ApplicationManageController>();
  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cGrey2Color,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kAppBarHeight),
        child: CustomAppBar(
          title: title,
          onBack: () => Get.back(),
          action: [
            CustomButton(
              label: CRGIcons.remarks,
              onPressed: () => _applicationManageController.addRemarkAlertDialog(context),
            )
          ],
        ),
      ),
      body: SizedBox(
        height: height - kAppBarHeight,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomListTile(
                  leading: const CircularLeading(icon: CRGIcons.user),
                  title: title,
                ),
                kH16sizedBox,
                Obx(
                  () => ListView.builder(
                    itemCount: 5,
                    key: Key('builder ${_applicationManageController.selectedMoreDetailsExpansionTile.toString()}'),
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(0.0),
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: kSmallPaddingUnit * 4),
                        child: CustomExpansionTile(
                          title: _applicationManageController.extensionTileTitle[index],
                          selected: _applicationManageController.selectedMoreDetailsExpansionTile,
                          index: index,
                          expansionTileChildren: _applicationManageController.extensionTileContent()[index],
                        ),
                      );
                    },
                  ),
                ),
                kH4sizedBox,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
