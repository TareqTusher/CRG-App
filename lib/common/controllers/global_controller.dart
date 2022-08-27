import 'package:crg_flutter_app/utils/constants/imports.dart';
import 'package:intl/intl.dart';

class GlobalController extends GetxController {
  final RxInt selectedBottomIndex = RxInt(0);

  final RxMap appLang = RxMap({'langCode': 'en', 'countryCode': 'US'});
  final List monthList = [ksJanuary.tr, ksFebruary.tr, ksMarch.tr, ksApril.tr, ksMay.tr, ksJune.tr, ksJuly.tr, ksAugust.tr, ksSeptember.tr, ksOctober.tr, ksNovember.tr, ksDecember.tr];

  //* info:: common date picker
  Future<dynamic> selectDate(BuildContext context, {required DateTime initDate, DateTime? firstDate, DateTime? lastDate}) async {
    final RxList<dynamic> dateData = RxList<dynamic>([]);
    final RxString appDate = RxString("");
    final RxString serverDate = RxString("");
    final DateFormat appFormatter = DateFormat('d. MMM yyyy', appLang['langCode']);
    final DateFormat serverFormatter = DateFormat('dd-MM-yyyy', 'en');
    final DateTime? pickedDate = await showDatePicker(
      locale: Locale(
        appLang['langCode'],
        appLang['countryCode'],
      ),
      context: context,
      builder: calendarTheme,
      initialDate: initDate,
      firstDate: firstDate??DateTime(2000),
      lastDate: lastDate ?? DateTime(3000),
    );
    if (pickedDate != null) {
      appDate.value = appFormatter.format(pickedDate);
      serverDate.value = serverFormatter.format(pickedDate);
      dateData.clear();
      dateData.add(appDate.value);
      dateData.add(serverDate.value);
      dateData.add(pickedDate);
      return dateData;
    } else {
      appDate.value = appFormatter.format(initDate);
      serverDate.value = serverFormatter.format(initDate);
      dateData.clear();
      dateData.add(appDate.value);
      dateData.add(serverDate.value);
      dateData.add(pickedDate);
      return dateData;
    }
  }
}
