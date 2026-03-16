import 'package:flutter/services.dart';

class PlatformBridge {
  static const _channel = MethodChannel("password_manager/platform");

  static Future<void> openAutofillSettings() async {
    await _channel.invokeMethod("openAutofillSettings");
  }

  static Future<bool> isAutofillEnabled() async {
    final result = await _channel.invokeMethod<bool>("isAutofillEnabled");
    return result ?? false;
  }
}