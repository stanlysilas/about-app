import 'package:about_app/core/constants/app_constants.dart';
import 'package:about_app/data/models/config_model.dart';

class ConfigParser {
  static ConfigModel parse(Map<String, dynamic> json) {
    final config = ConfigModel.fromJson(json);

    final ids = <String>{};

    for (final person in config.people) {
      if (person.id.isEmpty) {
        throw Exception("Person ID cannot be empty");
      }
      if (ids.contains(person.id)) {
        throw Exception("Duplicate ID found: ${person.id}");
      }
      if (person.id == AppConstants.reservedPersonId) {
        throw Exception("Reserved ID cannot be used: ${person.id}");
      }
      ids.add(person.id);
    }
    return config;
  }
}
