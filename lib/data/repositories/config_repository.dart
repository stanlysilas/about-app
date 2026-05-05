import 'dart:convert';
import 'dart:io';

import 'package:about_app/core/constants/app_constants.dart';
import 'package:about_app/core/services/parser/config_parser.dart';
import 'package:about_app/data/models/config_model.dart';
import 'package:about_app/data/models/person_model.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class ConfigRepository {
  static List<Person> buildPeopleList(ConfigModel? config) {
    final List<Person> result = [];

    result.add(AppConstants.corePerson);

    if (config != null) {
      result.addAll(config.people);
    }
    return result;
  }

  static Future<ConfigModel?> loadConfig() async {
    final paths = [
      await _getDevPath(),
      "/data/system/about_config.json",
      "/vendor/etc/about_config.json",
      "/system/etc/about_config.json",
    ];

    for (final path in paths) {
      final file = File(path);

      debugPrint("Checking path: $path");

      if (await file.exists()) {
        debugPrint("FOUND FILE at: $path");

        try {
          final content = await file.readAsString();
          debugPrint("FILE CONTENT: $content");

          final json = jsonDecode(content);
          return ConfigParser.parse(json);
        } catch (e) {
          debugPrint("PARSE ERROR: $e");
          rethrow;
        }
      } else {
        debugPrint("NOT FOUND: $path");
      }
    }

    return null;
  }

  static Future _getDevPath() async {
    final dir = await getExternalStorageDirectory();
    return "${dir!.path}/about_config.json";
  }
}
