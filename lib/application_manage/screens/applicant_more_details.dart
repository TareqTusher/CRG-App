import 'package:crg_flutter_app/application_manage/controller/application_manage_controller.dart';
import 'package:crg_flutter_app/common/widgets/app_bar/custom_appbar.dart';
import 'package:crg_flutter_app/utils/constants/imports.dart';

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
          action: const [CustomButton(label: CRGIcons.remarks)],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (c, i) {
                  return Column(
                    children: [
                      Padding(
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
                                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                                itemCount: 3,
                                physics: const NeverScrollableScrollPhysics(),
                                key: Key('builder ${_applicationManageController.selectedMoreDetailsExpansionTile.toString()}'),
                                itemBuilder: (context, i) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: kSmallPaddingUnit * 4),
                                    child: IntrinsicHeight(
                                      child: CustomExpansionTile(
                                        title: 'title',
                                        selected: _applicationManageController.selectedMoreDetailsExpansionTile,
                                        index: i,
                                        borderColor: cGrey3Color,
                                        expansionTileChildren: _applicationManageController.extensionTileContent(),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  );
                },
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                children: [
                  const Expanded(child: kH20sizedBox),
                  CustomButton(
                    label: ksDelete,
                    buttonColor: cWarningColor,
                    onPressed: () => Get.back(),
                  ),
                  kH40sizedBox,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
