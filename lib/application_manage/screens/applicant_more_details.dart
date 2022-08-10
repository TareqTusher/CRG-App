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
          action: const [CustomButton(label: CRGIcons.remarks)],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: kHorizontalPadding),
        height: height - kAppBarHeight,
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildBuilderDelegate((c, i) {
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
                          SingleChildScrollView(
                            child: ListView.builder(
                              itemCount: 5,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              padding: const EdgeInsets.all(0.0),
                              itemBuilder: (BuildContext context, int index) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: kSmallPaddingUnit * 4),
                                  child: CustomExpansionTile(
                                    title: 'title',
                                    selected: _applicationManageController.selectedMoreDetailsExpansionTile,
                                    index: i,
                                    expansionTileChildren: _applicationManageController.extensionTileContent()[index],
                                  ),
                                );
                              },
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                );
              }, childCount: 1),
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
