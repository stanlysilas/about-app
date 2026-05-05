import 'package:about_app/data/models/person_model.dart';

class ConfigModel {
  final int version;
  final List<Person> people;
  final Overrides? overrides;

  const ConfigModel({
    required this.version,
    required this.people,
    this.overrides,
  });

  factory ConfigModel.fromJson(Map<String, dynamic> json) {
    return ConfigModel(
      version: json['version'] ?? 1,
      people:
          (json['people'] as List<dynamic>?)
              ?.map((e) => Person.fromJson(e))
              .toList() ??
          [],
      overrides: json['overrides'] != null
          ? Overrides.fromJson(json['overrides'])
          : null,
    );
  }
}

class Overrides {
  final String? romName;
  final String? romLogo;

  const Overrides({this.romName, this.romLogo});

  factory Overrides.fromJson(Map<String, dynamic> json) {
    return Overrides(romName: json['romName']);
  }
}
