// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M4: 2-Step QR + GPS Check-In (/api/qr/verify -> /api/attendance/check-in)
// Sprint 1: Ready 2-Step Check-In Engine (Test Token/GPS) | Sprint 2: Add live Camera QR (mobile_scanner) + GPS (geolocator)
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/device_helper.dart';

class QrCheckInScreen extends StatefulWidget {
  const QrCheckInScreen({super.key});

  @override
  State<QrCheckInScreen> createState() => _QrCheckInScreenState();
}

class _QrCheckInScreenState extends State<QrCheckInScreen> {
  final _tokenCtrl = TextEditingController();
  final _latCtrl = TextEditingController(text: '11.55637380');
  final _lonCtrl = TextEditingController(text: '104.92820990');
  bool _loading = false;

  @override
  void dispose() {
    _tokenCtrl.dispose();
    _latCtrl.dispose();
    _lonCtrl.dispose();
    super.dispose();
  }

  Future<void> _executeTwoStepCheckIn() async {
    final rawQr = _tokenCtrl.text.trim();
    if (!rawQr.contains('|')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('សូមបញ្ចូល QR Token ត្រឹមត្រូវ (sessionId|nonce|ts|sig)')),
      );
      return;
    }

    setState(() => _loading = true);
    try {
      final sessionId = int.parse(rawQr.split('|').first);
      final lat = double.parse(_latCtrl.text.trim());
      final lon = double.parse(_lonCtrl.text.trim());
      final deviceUuid = await DeviceHelper.getOrCreateDeviceUuid();

      // ជំហានទី ១៖ Verify QR ដោយមិនទាន់ស៊ី Nonce
      final verifyRes = await ApiService.instance.verifyQr(
        sessionId: sessionId,
        qrToken: rawQr,
        deviceUuid: deviceUuid,
        latitude: lat,
        longitude: lon,
      );
      if (verifyRes['success'] != true) {
        throw Exception(verifyRes['message'] ?? 'QR មិនត្រឹមត្រូវ');
      }

      // ជំហានទី ២៖ Check-In ជាផ្លូវការ (GPS + Device + Atomic Burn Nonce)
      final checkRes = await ApiService.instance.checkIn(
        sessionId: sessionId,
        qrToken: rawQr,
        deviceUuid: deviceUuid,
        latitude: lat,
        longitude: lon,
      );
      final data = Map<String, dynamic>.from(checkRes['data'] as Map);
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('✅ កត់ត្រាវត្តមានជោគជ័យ!', style: TextStyle(color: Color(0xFF166534))),
          content: Text(
            'ស្ថានភាព៖ ${data['status']}\nចម្ងាយពីបន្ទប់៖ ${data['distanceMeters']} ម៉ែត្រ',
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('យល់ព្រម'))],
        ),
      );
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('❌ មិនអាចកត់វត្តមានបានទេ', style: TextStyle(color: Color(0xFF9F1239))),
          content: Text(ApiService.extractError(e)),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('យល់ព្រម'))],
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.t('scanQrTitle'))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.slate900,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Icon(Icons.qr_code_scanner_rounded, size: 72, color: Color(0xFF38BDF8)),
                SizedBox(height: 8),
                Text(
                  'Sprint 1: 2-Step Verify → Check-In Engine Ready\n(សប្ដាហ៍ទី ២ នឹងបើក Live Camera QR + Real GPS)',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 12.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _tokenCtrl,
            decoration: const InputDecoration(labelText: 'QR Token (សម្រាប់តេស្ត API ២ ជំហាន)'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _latCtrl,
                  decoration: const InputDecoration(labelText: 'Latitude'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _lonCtrl,
                  decoration: const InputDecoration(labelText: 'Longitude'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _loading ? null : _executeTwoStepCheckIn,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: _loading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                  )
                : const Text('ផ្ទៀងផ្ទាត់ & កត់ត្រាវត្តមាន (2-Step Check-In)'),
          ),
        ],
      ),
    );
  }
}
