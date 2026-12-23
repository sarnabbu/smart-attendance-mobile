// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M4: Live Camera Dynamic QR + Real GPS 2-Step Check-In
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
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
  MobileScannerController? _scannerController;

  bool _manualMode = false;
  bool _torchOn = false;
  bool _processing = false;
  Position? _position;
  String? _gpsError;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _scannerController = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        facing: CameraFacing.back,
      );
    }
    _fetchGps();
  }

  @override
  void dispose() {
    _scannerController?.dispose();
    _tokenCtrl.dispose();
    _latCtrl.dispose();
    _lonCtrl.dispose();
    super.dispose();
  }

  Future<Position?> _fetchGps() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        if (mounted) setState(() => _gpsError = 'សូមបើក GPS លើទូរស័ព្ទ!');
        return null;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        if (mounted) setState(() => _gpsError = 'សូមអនុញ្ញាតសិទ្ធិ GPS ដើម្បីកត់ត្រាវត្តមាន!');
        return null;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );
      if (mounted) {
        setState(() {
          _position = pos;
          _gpsError = null;
          _latCtrl.text = pos.latitude.toStringAsFixed(8);
          _lonCtrl.text = pos.longitude.toStringAsFixed(8);
        });
      }
      return pos;
    } catch (e) {
      if (mounted) setState(() => _gpsError = 'មិនអាចចាប់ GPS បានទេ៖ $e');
      return null;
    }
  }

  Future<void> _onBarcodeDetect(BarcodeCapture capture) async {
    if (_processing || _manualMode) return;
    final rawQr = capture.barcodes.firstOrNull?.rawValue?.trim();
    if (rawQr == null || !rawQr.contains('|')) return;

    await _executeTwoStepCheckIn(rawQr: rawQr, useLiveGps: true);
  }

  Future<void> _executeTwoStepCheckIn({
    required String rawQr,
    required bool useLiveGps,
  }) async {
    if (_processing) return;
    if (!rawQr.contains('|')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('សូមបញ្ចូល QR Token ត្រឹមត្រូវ (sessionId|nonce|ts|sig)')),
      );
      return;
    }

    setState(() => _processing = true);
    try {
      final sessionId = int.parse(rawQr.split('|').first);
      double lat;
      double lon;
      if (useLiveGps) {
        final pos = _position ?? await _fetchGps();
        if (pos == null) {
          throw Exception(_gpsError ?? 'មិនអាចទាញទីតាំង GPS ពិតបានទេ!');
        }
        lat = pos.latitude;
        lon = pos.longitude;
      } else {
        lat = double.parse(_latCtrl.text.trim());
        lon = double.parse(_lonCtrl.text.trim());
      }

      final deviceUuid = await DeviceHelper.getOrCreateDeviceUuid();

      // ជំហានទី ១៖ ផ្ទៀងផ្ទាត់ QR បឋម (Backend មិនទាន់ស៊ី Nonce ទេ!)
      final verifyRes = await ApiService.instance.verifyQr(
        sessionId: sessionId,
        qrToken: rawQr,
        deviceUuid: deviceUuid,
        latitude: lat,
        longitude: lon,
      );
      if (verifyRes['success'] != true) {
        throw Exception(verifyRes['message'] ?? 'កូដ QR មិនត្រឹមត្រូវ');
      }

      // ជំហានទី ២៖ Check-In ជាផ្លូវការ (GPS Geofence + Device + Atomic Burn Nonce)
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
      if (mounted) setState(() => _processing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.t('scanQrTitle')),
        actions: [
          if (!_manualMode && _scannerController != null)
            IconButton(
              tooltip: 'Flashlight',
              onPressed: () async {
                await _scannerController?.toggleTorch();
                setState(() => _torchOn = !_torchOn);
              },
              icon: Icon(_torchOn ? Icons.flash_on_rounded : Icons.flash_off_rounded),
            ),
          IconButton(
            tooltip: _manualMode ? 'Camera Mode' : 'Manual Test Mode',
            onPressed: () => setState(() => _manualMode = !_manualMode),
            icon: Icon(_manualMode ? Icons.qr_code_scanner_rounded : Icons.keyboard_alt_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          // Live GPS Status Strip
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            color: _position != null
                ? const Color(0xFFDCFCE7)
                : (_gpsError != null ? const Color(0xFFFFE4E6) : AppColors.sky100),
            child: Row(
              children: [
                Icon(
                  Icons.my_location_rounded,
                  size: 18,
                  color: _position != null ? const Color(0xFF166534) : AppColors.ocean700,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _position != null
                        ? 'GPS Ready: ${_position!.latitude.toStringAsFixed(5)}, ${_position!.longitude.toStringAsFixed(5)} (±${_position!.accuracy.toStringAsFixed(0)}m)'
                        : (_gpsError ?? 'កំពុងចាប់ទីតាំង GPS...'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
                InkWell(
                  onTap: _fetchGps,
                  child: const Icon(Icons.refresh_rounded, size: 18, color: AppColors.ocean700),
                ),
              ],
            ),
          ),
          Expanded(
            child: _manualMode || _scannerController == null
                ? _buildManualBody()
                : _buildCameraBody(),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraBody() {
    return Stack(
      children: [
        MobileScanner(
          controller: _scannerController,
          onDetect: _onBarcodeDetect,
        ),
        Center(
          child: Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF38BDF8), width: 3),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        Positioned(
          left: 20,
          right: 20,
          bottom: 24,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'តម្រង់កាមេរ៉ាទៅកូដ Dynamic QR លើអេក្រង់ Projector របស់លោកគ្រូ',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        if (_processing)
          Container(
            color: Colors.black54,
            child: const Center(child: CircularProgressIndicator(color: Colors.white)),
          ),
      ],
    );
  }

  Widget _buildManualBody() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(
          controller: _tokenCtrl,
          decoration: const InputDecoration(labelText: 'QR Token (sessionId|nonce|ts|sig)'),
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
          onPressed: _processing
              ? null
              : () => _executeTwoStepCheckIn(rawQr: _tokenCtrl.text.trim(), useLiveGps: false),
          icon: const Icon(Icons.check_circle_outline_rounded),
          label: _processing
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
              : Text(AppStrings.t('checkInBtn')),
        ),
      ],
    );
  }
}
