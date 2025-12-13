import 'package:crg_flutter_app/features/lease_manage/widgets/leased_details_mock_data.dart';
import 'package:crg_flutter_app/features/lease_manage/widgets/leased_property_mock_data.dart';
import 'package:crg_flutter_app/features/property_manage/providers/leased_manage/leased_manage_state.dart';
import 'package:flutter_riverpod/legacy.dart';

class PropertyNotifier extends StateNotifier<LeasedManageState> {
  PropertyNotifier() : super(LeasedManageState()) {
    fetchProperties();
    fetchLeasedDetails();
  }


  Future<void> fetchProperties() async {
    final data = await LeasedPropertyData().fetchMockUser();
    state = state.copyWith(leasedPropertyModel: data);
  }
Future<void> fetchLeasedDetails() async {
    final data = await LeasedDetailsData().fetchdata();
    state = state.copyWith(leasedDetailsModel: data);
  }

}

final leaseManageProvider = StateNotifierProvider<PropertyNotifier, LeasedManageState>((ref) {
  return PropertyNotifier();
});
