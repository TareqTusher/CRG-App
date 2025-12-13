import 'package:crg_flutter_app/features/property_manage/providers/rent_manage/rent_manage_state.dart';
import 'package:crg_flutter_app/features/rent_manage/widgets/details_mock_data.dart';
import 'package:crg_flutter_app/features/rent_manage/widgets/rent_details_mock_data.dart';
import 'package:crg_flutter_app/features/rent_manage/widgets/rent_list_mock_data.dart';
import 'package:flutter_riverpod/legacy.dart';

class RentManageNotifier extends StateNotifier<RentManageState> {
  RentManageNotifier() : super(RentManageState()) {
    fetchProperties();
    fetchRentDetailsData();
    fetchDetailsData();
  }

  Future<void> fetchProperties() async {
    final data = await RentListData().fetchMockUser();
    state = state.copyWith(rentListModel: data);
  }

  Future<void> fetchRentDetailsData() async {
    final data = await RentDetailsData().fetchData();
    state = state.copyWith(rentDetailsModel: data);
  }

  Future<void> fetchDetailsData() async {
    final data = await DetailsData().fetchData();
    state = state.copyWith(detailsModel: data);
  }
}

final rentManageProvider = StateNotifierProvider<RentManageNotifier, RentManageState>((ref) {
  return RentManageNotifier();
});
