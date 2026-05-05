import 'package:flutter/services.dart';

class DeviceService {
  static const _channel = MethodChannel('about_app/device');

  static Future<Map<String, dynamic>> getDeviceInfo() async {
    final result = await _channel.invokeMethod('getDeviceInfo');
    return Map<String, dynamic>.from(result);
  }
}
