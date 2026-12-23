// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M2: Student Registration (Card OCR or Temporary Profile)
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../core/api_service.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/card_ocr_helper.dart';
import '../core/device_helper.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _majorCtrl = TextEditingController();
  final _facultyCtrl = TextEditingController();
  final _cardCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _ocrRawCtrl = TextEditingController();
  bool _hasCard = false;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _majorCtrl.dispose();
    _facultyCtrl.dispose();
    _cardCtrl.dispose();
    _passCtrl.dispose();
    _ocrRawCtrl.dispose();
    super.dispose();
  }

  Future<void> _scanCardWithCamera(ImageSource source) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final d = await CardOcrHelper.scanAndParseCard(source: source);
      if (d == null) return;
      setState(() {
        if (d['studentCode'] != null) _cardCtrl.text = d['studentCode'].toString();
        if (d['name'] != null) _nameCtrl.text = d['name'].toString();
        if (d['major'] != null) _majorCtrl.text = d['major'].toString();
        if (d['faculty'] != null) _facultyCtrl.text = d['faculty'].toString();
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ ស្កេន និងបំបែកព័ត៌មានកាត BBU ជោគជ័យ!')),
      );
    } catch (e) {
      setState(() => _error = ApiService.extractError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _parseOcrText() async {
    if (_ocrRawCtrl.text.trim().isEmpty) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await ApiService.instance.parseCardOcr(_ocrRawCtrl.text.trim());
      final d = Map<String, dynamic>.from((res['data'] as Map?) ?? {});
      setState(() {
        if (d['studentCode'] != null) _cardCtrl.text = d['studentCode'].toString();
        if (d['name'] != null) _nameCtrl.text = d['name'].toString();
        if (d['major'] != null) _majorCtrl.text = d['major'].toString();
        if (d['faculty'] != null) _facultyCtrl.text = d['faculty'].toString();
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ បំបែកព័ត៌មានកាត BBU ជោគជ័យ!')),
      );
    } catch (e) {
      setState(() => _error = ApiService.extractError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final payload = <String, dynamic>{
        'name': _nameCtrl.text.trim(),
        'phone': _phoneCtrl.text.trim(),
        'major': _majorCtrl.text.trim(),
        'password': _passCtrl.text,
        if (_facultyCtrl.text.trim().isNotEmpty) 'faculty': _facultyCtrl.text.trim(),
        if (_hasCard && _cardCtrl.text.trim().isNotEmpty)
          'studentCode': _cardCtrl.text.trim().toUpperCase(),
      };
      final res = await ApiService.instance.registerStudent(payload);
      final data = Map<String, dynamic>.from(res['data'] as Map);
      await ApiService.instance.saveToken(data['accessToken'].toString());
      await DeviceHelper.autoBindCurrentDevice();
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
        (_) => false,
      );
    } catch (e) {
      setState(() => _error = ApiService.extractError(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.t('registerTitle'))),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: SwitchListTile(
                title: Text(
                  AppStrings.t('hasCardMode'),
                  style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.ocean900),
                ),
                subtitle: Text(AppStrings.t('noCardSub'), style: const TextStyle(fontSize: 12)),
                value: _hasCard,
                activeThumbColor: AppColors.ocean600,
                onChanged: (v) => setState(() => _hasCard = v),
              ),
            ),
            if (_hasCard) ...[
              const SizedBox(height: 12),
              Card(
                color: AppColors.sky100,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        '🪪 ស្កេនកាតនិស្សិត BBU (Offline ML Kit OCR Auto-Fill)',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.ocean900),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _loading ? null : () => _scanCardWithCamera(ImageSource.camera),
                              icon: const Icon(Icons.camera_alt_rounded, size: 18),
                              label: const Text('ថតកាត BBU', maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _loading ? null : () => _scanCardWithCamera(ImageSource.gallery),
                              icon: const Icon(Icons.photo_library_outlined, size: 18),
                              label: const Text('រើសរូបកាត', maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _ocrRawCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          hintText: 'ឬ Paste អត្ថបទ OCR ដើម្បីតេស្ត Auto-Fill...',
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextButton.icon(
                        onPressed: _loading ? null : _parseOcrText,
                        icon: const Icon(Icons.document_scanner_outlined, size: 18),
                        label: const Text('បំបែកអត្ថបទ OCR Auto-Fill'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE4E6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(_error!, style: const TextStyle(color: Color(0xFF9F1239), fontSize: 12.5)),
              ),
            ],
            const SizedBox(height: 14),
            TextFormField(
              controller: _nameCtrl,
              decoration: InputDecoration(labelText: AppStrings.t('fullName')),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលឈ្មោះ' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: AppStrings.t('phone')),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលលេខទូរស័ព្ទ' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _majorCtrl,
              decoration: InputDecoration(labelText: AppStrings.t('major')),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលជំនាញសិក្សា' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _facultyCtrl,
              decoration: InputDecoration(labelText: AppStrings.t('faculty')),
            ),
            if (_hasCard) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _cardCtrl,
                decoration: InputDecoration(labelText: AppStrings.t('studentCode')),
              ),
            ],
            const SizedBox(height: 12),
            TextFormField(
              controller: _passCtrl,
              obscureText: true,
              decoration: InputDecoration(labelText: AppStrings.t('passwordMin8')),
              validator: (v) => (v == null || v.length < 8) ? 'ពាក្យសម្ងាត់ត្រូវមានយ៉ាងតិច ៨ ខ្ទង់' : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.2),
                    )
                  : Text(AppStrings.t('createAccount')),
            ),
          ],
        ),
      ),
    );
  }
}
