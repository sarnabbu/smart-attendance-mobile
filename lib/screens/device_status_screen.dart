// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M7: 1-Student-1-Device Security Status
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/device_helper.dart';

class DeviceStatusScreen extends StatefulWidget {
  const DeviceStatusScreen({super.key});

  @override
  State<DeviceStatusScreen> createState() => _DeviceStatusScreenState();
}

class _DeviceStatusScreenState extends State<DeviceStatusScreen> {
  Map<String, dynamic>? _device;
  String _localUuid = '';
  bool _loading = true;
  bool _binding = false;
  String? _statusMsg;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _statusMsg = null;
    });
    _localUuid = await DeviceHelper.getOrCreateDeviceUuid();
    try {
      final res = await ApiService.instance.getMyDevice();
      if (!mounted) return;
      setState(() => _device = res['data'] is Map ? Map<String, dynamic>.from(res['data'] as Map) : null);
    } catch (e) {
      if (mounted) {
        setState(() {
          _device = null;
          _statusMsg = ApiService.extractError(e);
        });
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _bindNow() async {
    setState(() => _binding = true);
    try {
      final meta = await DeviceHelper.getDeviceInfo();
      await ApiService.instance.bindDevice(_localUuid, meta.name, meta.platform);
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ApiService.extractError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _binding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bound = _device != null && _device!['isActive'] == true;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.t('deviceTitle')),
        actions: [IconButton(onPressed: _load, icon: const Icon(Icons.refresh_rounded))],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: bound ? const Color(0xFFDCFCE7) : AppColors.sky100,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: bound ? AppColors.success : AppColors.sky200),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        bound ? Icons.verified_user_rounded : Icons.phonelink_lock_rounded,
                        size: 52,
                        color: bound ? const Color(0xFF166534) : AppColors.ocean600,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        bound ? 'បានចងភ្ជាប់ទូរស័ព្ទរួចរាល់ (ACTIVE)' : 'មិនទាន់បានចងភ្ជាប់ទូរស័ព្ទទេ',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: bound ? const Color(0xFF166534) : AppColors.ocean900,
                        ),
                      ),
                      if (_device != null) ...[
                        const SizedBox(height: 4),
                        Text('${_device!['deviceName']} (${_device!['platform']})'),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        title: const Text('Local Device UUID'),
                        subtitle: Text(_localUuid, style: const TextStyle(fontSize: 11.5)),
                      ),
                      if (_statusMsg != null) ...[
                        const Divider(height: 1),
                        ListTile(title: Text(_statusMsg!, style: const TextStyle(fontSize: 12))),
                      ],
                    ],
                  ),
                ),
                if (!bound) ...[
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _binding ? null : _bindNow,
                    icon: const Icon(Icons.link_rounded),
                    label: Text(AppStrings.t('bindNow')),
                  ),
                ],
                const SizedBox(height: 16),
                const Text(
                  '💡 បើអ្នកប្ដូរទូរស័ព្ទថ្មី សូមប្រាប់លោកគ្រូដោះសោឧបករណ៍តាម Web Portal (Form 07) រួចចុច «ចងភ្ជាប់ទូរស័ព្ទនេះឥឡូវ» ម្ដងទៀត។',
                  style: TextStyle(color: AppColors.slate600, fontSize: 12.5),
                ),
              ],
            ),
    );
  }
}
