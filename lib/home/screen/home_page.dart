import 'package:crg_flutter_app/common/common_imports.dart';
import 'package:crg_flutter_app/home/home_imports.dart';

class HomeWidget extends StatelessWidget {
  HomeWidget({Key? key}) : super(key: key);

  final HomeController _homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).viewPadding.top),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kH20sizedBox,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kSmallPaddingUnit * 5),
                child: Text(
                  ksWelcome.tr,
                  style: h1TextStyle(cMainBlackColor),
                ),
              ),
              kH40sizedBox,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                child: CustomTextField(
                  label: ksSearchProperty.tr,
                  textEditingController: _homeController.homeSearchTextEditingController,
                  isSearch: true,
                  inputAction: TextInputAction.done,
                ),
              ),
              kH16sizedBox,
              Padding(
                padding: const EdgeInsets.only(left: kHorizontalPadding, right: k8Padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(ksProperty, style: titleTextStyle(cMainBlackColor)),
                    CustomButton(
                      label: ksSeeAll,
                      isTextButton: true,
                      onPressed: () {},
                    )
                  ],
                ),
              ),
              kH16sizedBox,
              SizedBox(
                height: height > kSmallDeviceSizeLimit ? kPropertyListItemHeight : (kPropertyListItemHeight - 10),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: propertyListData.length,
                  itemBuilder: (BuildContext listContext, int index) {
                    var _item = propertyListData[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        left: kHorizontalPadding,
                        right: index == (propertyListData.length - 1) ? kHorizontalPadding : 0,
                      ),
                      child: PropertyItemContainer(
                        item: _item,
                        onPressed: () {
                          //todo:: add page navigation
                        },
                      ),
                    );
                  },
                ),
              ),
              kH20sizedBox,
              Padding(
                padding: const EdgeInsets.only(left: kHorizontalPadding, right: k8Padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(ksServiceRequest, style: titleTextStyle(cMainBlackColor)),
                    CustomButton(
                      label: ksSeeAll,
                      isTextButton: true,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              kH16sizedBox,
              SizedBox(
                height: height > kSmallDeviceSizeLimit ? kServiceRequestListItemHeight : (kServiceRequestListItemHeight - 5),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: serviceRequestListData.length,
                  itemBuilder: (BuildContext listContext, int index) {
                    var _item = serviceRequestListData[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        left: kHorizontalPadding,
                        right: index == (serviceRequestListData.length - 1) ? kHorizontalPadding : 0,
                      ),
                      child: ServiceRequestItemContainer(
                        item: _item,
                        onPressed: () {
                          //todo:: add page navigation
                        },
                      ),
                    );
                  },
                ),
              ),
              kH20sizedBox,
              Padding(
                padding: const EdgeInsets.only(left: kHorizontalPadding, right: k8Padding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(ksApplicationRequest, style: titleTextStyle(cMainBlackColor)),
                    CustomButton(
                      label: ksSeeAll,
                      isTextButton: true,
                      onPressed: () {},
                    )
                  ],
                ),
              ),
              kH16sizedBox,
              ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: serviceRequestListData.length,
                itemBuilder: (BuildContext listContext, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: k8Padding),
                    child: CustomListTile(
                      leading: const CircularLeading(),
                      isNew: true,
                      title: "Light Repairing",
                      subtitle: "Property House of Huston",
                      trailing: Icon(
                        CRGIcons.rightArrow,
                        color: cGrey1Color,
                        size: height > kSmallDeviceSizeLimit ? kIconSize24 : kIconSize20,
                      ),
                    ),
                  );
                },
              ),
              kH16sizedBox,
            ],
          ),
        ),
      ),
    );
  }
}
