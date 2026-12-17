// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M3: Student Home & Attendance History
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> _classes = [];
  List<Map<String, dynamic>> _history = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        ApiService.instance.getEnrolledClasses(),
        ApiService.instance.getMyHistory(),
      ]);
      if (!mounted) return;
      setState(() {
        _classes = results[0];
        _history = results[1];
      });
    } catch (e) {
      if (mounted) setState(() => _error = ApiService.extractError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final presentCount = _history.where((h) => h['status'] == 'PRESENT').length;
    final lateCount = _history.where((h) => h['status'] == 'LATE').length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${AppStrings.t('appName')} • ${AppStrings.t('studentPortal')}'),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh_rounded)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.ocean900, AppColors.ocean600, AppColors.cobalt600],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Expanded(child: _statBox('ថ្នាក់សរុប', '${_classes.length}')),
                  Expanded(child: _statBox('មកទាន់', '$presentCount')),
                  Expanded(child: _statBox('យឺត', '$lateCount')),
                ],
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: AppColors.danger)),
            ],
            const SizedBox(height: 18),
            Text('ថ្នាក់រៀនរបស់ខ្ញុំ', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            if (_loading)
              const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator()))
            else if (_classes.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(18),
                  child: Text('មិនទាន់មានថ្នាក់រៀនទេ។ ចុច Tab «ចូលថ្នាក់» ដើម្បីវាយកូដ BBU-XXXX ពីលោកគ្រូ!'),
                ),
              )
            else
              ..._classes.map(
                (c) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.sky100,
                      child: const Icon(Icons.school_rounded, color: AppColors.ocean600),
                    ),
                    title: Text(
                      '${c['code'] ?? ''} — ${c['name'] ?? ''}',
                      style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.ocean900),
                    ),
                    subtitle: Text('គ្រូបង្រៀន៖ ${c['teacherName'] ?? '-'}'),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Text('ប្រវត្តិវត្តមានថ្មីៗ', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            if (!_loading && _history.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('មិនទាន់មានប្រវត្តិស្កេនវត្តមានទេ។ ចុចប៊ូតុង + នៅកណ្ដាលខាងក្រោមដើម្បីស្កេន QR!'),
                ),
              )
            else
              ..._history.take(10).map(
                (h) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text('Session #${h['sessionId']} • ${h['distanceMeters'] ?? '-'}m'),
                    subtitle: Text('${h['verifiedAt'] ?? ''}'),
                    trailing: Chip(
                      label: Text('${h['status'] ?? ''}'),
                      backgroundColor: h['status'] == 'PRESENT'
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFFEF3C7),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String label, String val) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(val, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Colors.white70),
        ),
      ],
    );
  }
}
