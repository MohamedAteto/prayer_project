import 'package:flutter/foundation.dart';
import 'package:prayer_project/Services/prayer_services.dart';
import 'package:prayer_project/models/prayer_model.dart';

class prayer_provder extends ChangeNotifier {
  PrayerModel? prayerTimes;

  Future<void> requestPrayers() async {
    prayerTimes = await PrayerServices.getPrayers();
    notifyListeners();
  }
}
