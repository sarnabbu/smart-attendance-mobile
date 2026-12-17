// OWNER: ខី វណ្ណារ៉ុង ONLY — Verified 100% against smart-attendance-backend (commit aab03b7)
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String defaultBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );

  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'smartattend_jwt';
  static const _baseUrlPrefKey = 'smartattend_base_url';

  static final ApiService instance = ApiService._internal();
  late final Dio dio;

  ApiService._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: defaultBaseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: _tokenKey);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_baseUrlPrefKey);
    if (saved != null && saved.trim().isNotEmpty) {
      dio.options.baseUrl = saved.trim();
    }
  }

  String get currentBaseUrl => dio.options.baseUrl;

  Future<void> setBaseUrl(String url) async {
    final normalized = url.trim().replaceAll(RegExp(r'/+$'), '');
    dio.options.baseUrl = normalized;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_baseUrlPrefKey, normalized);
  }

  Future<void> saveToken(String token) => _storage.write(key: _tokenKey, value: token);
  Future<String?> readToken() => _storage.read(key: _tokenKey);
  Future<void> clearToken() => _storage.delete(key: _tokenKey);

  static String extractError(Object err) {
    if (err is DioException) {
      final data = err.response?.data;
      if (data is Map && data['message'] != null) {
        return data['message'].toString();
      }
      if (err.type == DioExceptionType.connectionTimeout ||
          err.type == DioExceptionType.connectionError) {
        return 'មិនអាចភ្ជាប់ Backend Server បានទេ (${instance.currentBaseUrl})';
      }
      return 'Server Error (${err.response?.statusCode ?? 'Network'})';
    }
    return err.toString().replaceFirst('Exception: ', '');
  }

  // === Auth (M1 & M2) ===
  Future<Map<String, dynamic>> login(String identifier, String password) async {
    final res = await dio.post(
      '/api/auth/login',
      data: {'email': identifier.trim(), 'password': password},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> parseCardOcr(String rawText) async {
    final res = await dio.post(
      '/api/auth/parse-card-ocr',
      data: {'rawText': rawText},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> registerStudent(Map<String, dynamic> payload) async {
    final res = await dio.post(
      '/api/auth/register',
      data: {...payload, 'role': 'STUDENT'},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  // === Profile & Link Card Later (M6) ===
  Future<Map<String, dynamic>> getMyProfile() async {
    final res = await dio.get('/api/users/me');
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> linkStudentCard(Map<String, dynamic> payload) async {
    final res = await dio.put('/api/users/me/card', data: payload);
    return Map<String, dynamic>.from(res.data as Map);
  }

  // === Classes & Attendance History (M3 & M5) ===
  Future<List<Map<String, dynamic>>> getEnrolledClasses() async {
    final res = await dio.get('/api/classes/enrolled');
    final list = (res.data['data'] as List?) ?? [];
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<Map<String, dynamic>> joinClass(String inviteCode) async {
    final res = await dio.post(
      '/api/classes/join',
      data: {'inviteCode': inviteCode.trim().toUpperCase()},
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<List<Map<String, dynamic>>> getMyHistory() async {
    final res = await dio.get('/api/attendance/my-history');
    final list = (res.data['data'] as List?) ?? [];
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  // === Device Binding (M7) ===
  Future<Map<String, dynamic>> bindDevice(
    String deviceUuid,
    String deviceName,
    String platform,
  ) async {
    final res = await dio.post(
      '/api/devices/bind',
      data: {
        'deviceUuid': deviceUuid,
        'deviceName': deviceName,
        'platform': platform,
      },
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> getMyDevice() async {
    final res = await dio.get('/api/devices/my-device');
    return Map<String, dynamic>.from(res.data as Map);
  }

  // === 2-Step QR + GPS Check-In (M4) ===
  Future<Map<String, dynamic>> verifyQr({
    required int sessionId,
    required String qrToken,
    required String deviceUuid,
    required double latitude,
    required double longitude,
  }) async {
    final res = await dio.post(
      '/api/qr/verify',
      data: {
        'sessionId': sessionId,
        'qrToken': qrToken,
        'deviceUuid': deviceUuid,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> checkIn({
    required int sessionId,
    required String qrToken,
    required String deviceUuid,
    required double latitude,
    required double longitude,
  }) async {
    final res = await dio.post(
      '/api/attendance/check-in',
      data: {
        'sessionId': sessionId,
        'qrToken': qrToken,
        'deviceUuid': deviceUuid,
        'latitude': latitude,
        'longitude': longitude,
      },
    );
    return Map<String, dynamic>.from(res.data as Map);
  }
}
