// OWNER: ខី វណ្ណារ៉ុង ONLY — Persistent 1-Student-1-Device Helper
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';
import 'api_service.dart';

class DeviceHelper {
  static const _storage = FlutterSecureStorage();
  static const _uuidKey = 'smartattend_device_uuid';

  static Future<String> getOrCreateDeviceUuid() async {
    var id = await _storage.read(key: _uuidKey);
    if (id == null || id.isEmpty) {
      id = const Uuid().v4();
      await _storage.write(key: _uuidKey, value: id);
    }
    return id;
  }

  static Future<({String name, String platform})> getDeviceInfo() async {
    if (kIsWeb) return (name: 'Web Browser', platform: 'Web');
    final info = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      final a = await info.androidInfo;
      return (name: '${a.brand} ${a.model}', platform: 'Android');
    }
    if (Platform.isIOS) {
      final i = await info.iosInfo;
      return (name: i.utsname.machine, platform: 'iOS');
    }
    return (name: 'Student Device', platform: Platform.operatingSystem);
  }

  static Future<void> autoBindCurrentDevice() async {
    final uuid = await getOrCreateDeviceUuid();
    final meta = await getDeviceInfo();
    try {
      await ApiService.instance.bindDevice(uuid, meta.name, meta.platform);
    } catch (_) {
      // Ignore 409 if already bound to this phone; M7 screen shows full status.
    }
  }
}
