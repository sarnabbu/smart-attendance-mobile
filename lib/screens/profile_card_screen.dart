// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M6: Student Profile & Link BBU Card Later
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../core/api_service.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/card_ocr_helper.dart';
import 'login_screen.dart';

class ProfileCardScreen extends StatefulWidget {
  const ProfileCardScreen({super.key});

  @override
  State<ProfileCardScreen> createState() => _ProfileCardScreenState();
}

class _ProfileCardScreenState extends State<ProfileCardScreen> {
  final _cardCtrl = TextEditingController();
  Map<String, dynamic>? _user;
  bool _loading = true;
  bool _linking = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _cardCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await ApiService.instance.getMyProfile();
      if (!mounted) return;
      setState(() => _user = Map<String, dynamic>.from(res['data'] as Map));
    } catch (e) {
      if (mounted) setState(() => _error = ApiService.extractError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _scanCardToFill() async {
    setState(() => _linking = true);
    try {
      final d = await CardOcrHelper.scanAndParseCard(source: ImageSource.camera);
      if (d != null && d['studentCode'] != null) {
        _cardCtrl.text = d['studentCode'].toString();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('✅ ស្កេនបានលេខកាត៖ ${_cardCtrl.text}')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(ApiService.extractError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _linking = false);
    }
  }

  Future<void> _linkCard() async {
    final code = _cardCtrl.text.trim().toUpperCase();
    if (code.isEmpty) return;
    setState(() => _linking = true);
    try {
      final res = await ApiService.instance.linkStudentCard({
        'studentCode': code,
        'name': _user?['name'],
        'major': _user?['major'],
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res['message']?.toString() ?? 'ភ្ជាប់កាតជោគជ័យ!')),
      );
      _cardCtrl.clear();
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ApiService.extractError(e))),
      );
    } finally {
      if (mounted) setState(() => _linking = false);
    }
  }

  Future<void> _logout() async {
    await ApiService.instance.clearToken();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasCard = _user?['studentCode'] != null && _user!['studentCode'].toString().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.t('profileTitle')),
        actions: [
          IconButton(onPressed: _load, icon: const Icon(Icons.refresh_rounded)),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(18),
              children: [
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(_error!, style: const TextStyle(color: AppColors.danger)),
                  ),
                if (_user != null && !hasCard)
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.warning),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '⚠️ ${AppStrings.t('tempBannerTitle')}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF92400E),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _cardCtrl,
                          textCapitalization: TextCapitalization.characters,
                          decoration: const InputDecoration(
                            hintText: 'វាយលេខកាត BBU (ឧ. TB00081)',
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: _linking ? null : _scanCardToFill,
                                icon: const Icon(Icons.camera_alt_outlined, size: 18),
                                label: const Text('ស្កេនកាត OCR', maxLines: 1, overflow: TextOverflow.ellipsis),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _linking ? null : _linkCard,
                                child: Text(AppStrings.t('linkCardBtn'), maxLines: 1, overflow: TextOverflow.ellipsis),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                if (_user != null)
                  Card(
                    child: Column(
                      children: [
                        ListTile(title: Text(AppStrings.t('lblName')), trailing: Text('${_user!['name'] ?? '-'}')),
                        const Divider(height: 1),
                        ListTile(
                          title: Text(AppStrings.t('lblCard')),
                          trailing: Text(
                            hasCard ? '${_user!['studentCode']}' : AppStrings.t('lblTempCard'),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: hasCard ? AppColors.ocean700 : AppColors.warning,
                            ),
                          ),
                        ),
                        const Divider(height: 1),
                        ListTile(title: Text(AppStrings.t('lblPhone')), trailing: Text('${_user!['phone'] ?? '-'}')),
                        const Divider(height: 1),
                        ListTile(title: Text(AppStrings.t('lblMajor')), trailing: Text('${_user!['major'] ?? '-'}')),
                        const Divider(height: 1),
                        ListTile(title: Text(AppStrings.t('lblFaculty')), trailing: Text('${_user!['faculty'] ?? '-'}')),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.danger,
                    side: const BorderSide(color: AppColors.danger),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _logout,
                  icon: const Icon(Icons.logout_rounded),
                  label: Text(AppStrings.t('logout')),
                ),
                const SizedBox(height: 40),
              ],
            ),
    );
  }
}
