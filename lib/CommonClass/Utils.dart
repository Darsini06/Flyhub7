import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Utils {
  // ============================================================
  // 🌐 GRAPHQL ENDPOINT (ONLY ONE)
  // ============================================================

  /// ✅ Single GraphQL endpoint
  static const String graphqlUrl = "http://192.168.1.110:5001/graphql";

  // ============================================================
  // 🔥 TOAST
  // ============================================================

  static Widget bottomToast(BuildContext context, String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      fontSize: 15.0,
    );

    return const SizedBox.shrink();
  }

  // ============================================================
  // 🌐 INTERNET CHECK
  // ============================================================

  static Future<bool> checkInternetConnection() async {
    final connectivityResults = await Connectivity().checkConnectivity();
    return connectivityResults.contains(ConnectivityResult.mobile) ||
        connectivityResults.contains(ConnectivityResult.wifi);
  }

  // ============================================================
  // 📱 DEVICE INFORMATION
  // ============================================================

  /// Get unique device ID
  static Future<String> getDeviceId() async {
    String? deviceId = '';

    if (Platform.isAndroid) {
      deviceId = await FlutterUdid.udid; // Android device ID
    } else if (Platform.isIOS) {
      final iosInfo = await DeviceInfoPlugin().iosInfo;
      deviceId = iosInfo.identifierForVendor; // iOS device ID
    }

    return deviceId ?? '';
  }

  /// Get Android / iOS version
  static Future<String> checkAndroidVersion() async {
    final deviceInfo = DeviceInfoPlugin();
    String deviceVersion = '';

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      deviceVersion = androidInfo.version.release;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      deviceVersion = iosInfo.systemVersion;
    }

    return deviceVersion;
  }

  /// Get platform name
  static Future<String> platform() async {
    String devicePlatform = '';

    if (Platform.isAndroid) {
      devicePlatform = 'Android';
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      print(
        'Android ${androidInfo.version.release} (SDK ${androidInfo.version.sdkInt}), ${androidInfo.manufacturer} ${androidInfo.model}',
      );
    } else if (Platform.isIOS) {
      devicePlatform = 'iOS';
      final iosInfo = await DeviceInfoPlugin().iosInfo;
      print(
        '${iosInfo.systemName} ${iosInfo.systemVersion}, ${iosInfo.name} ${iosInfo.model}',
      );
    }

    return devicePlatform;
  }

  /// Get device model
  static Future<String> getDeviceModel(BuildContext context) async {
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      print(
        "Device: ${androidInfo.model}, Version: ${androidInfo.version.release}",
      );
      return androidInfo.model;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return '${iosInfo.name} ${iosInfo.systemVersion}';
    }

    return 'Device information not available';
  }

  // ============================================================
  // 🎨 COLOR UTILS
  // ============================================================

  static Color hexToColor(String hex) {
    hex = hex.replaceAll("#", "");
    if (hex.length == 6) {
      hex = "FF$hex"; // Add full opacity
    } else {
      hex = "FFE7F3EF"; // Default fallback color
    }
    return Color(int.parse("0x$hex"));
  }
}
