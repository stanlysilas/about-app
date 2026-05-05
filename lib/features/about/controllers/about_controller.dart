import 'package:about_app/core/services/platform/device_service.dart';
import 'package:about_app/data/models/config_model.dart';
import 'package:about_app/data/models/person_model.dart';
import 'package:about_app/data/repositories/config_repository.dart';
import 'package:flutter/material.dart';

class AboutController extends ChangeNotifier {
  List<Person> people = [];
  Map<String, dynamic>? deviceInfo;
  String? error;
  bool isLoading = true;
  Overrides? overrides;

  Future<void> load() async {
    try {
      isLoading = true;
      notifyListeners();
      final config = await ConfigRepository.loadConfig();

      if (config != null) {
        people = ConfigRepository.buildPeopleList(config);
        overrides = config.overrides;
      } else {
        people = ConfigRepository.buildPeopleList(null);
        overrides = null;
      }

      await loadDeviceInfo();
    } catch (e) {
      error = e.toString();
      debugPrint('ERROR: $error');
      people = ConfigRepository.buildPeopleList(null);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadDeviceInfo() async {
    try {
      deviceInfo = await DeviceService.getDeviceInfo();
      debugPrint("DEVICE INFO: $deviceInfo");
      notifyListeners();
    } catch (e) {
      debugPrint("DEVICE INFO ERROR: $e");
      deviceInfo = null;
    }
  }
}
