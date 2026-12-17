// OWNER: ខី វណ្ណារ៉ុង ONLY — Screen M1: Student Login (Style 9 Ocean Blue)
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/device_helper.dart';
import 'main_shell.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _idCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await ApiService.instance.login(_idCtrl.text, _passCtrl.text);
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

  Future<void> _openServerUrlDialog() async {
    final ctrl = TextEditingController(text: ApiService.instance.currentBaseUrl);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppStrings.t('serverUrl')),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(
            hintText: 'https://xxx.trycloudflare.com ឬ http://10.0.2.2:8080',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('បោះបង់')),
          ElevatedButton(
            onPressed: () async {
              if (ctrl.text.trim().isNotEmpty) {
                await ApiService.instance.setBaseUrl(ctrl.text);
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('រក្សាទុក'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: AppStrings.lang,
      builder: (context, langCode, _) {
        return Scaffold(
          backgroundColor: AppColors.sky50,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          tooltip: AppStrings.t('serverUrl'),
                          onPressed: _openServerUrlDialog,
                          icon: const Icon(Icons.dns_rounded, color: AppColors.ocean700),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.sky200),
                          ),
                          child: Row(
                            children: [
                              _langBtn('ខ្មែរ', 'km', langCode == 'km'),
                              _langBtn('EN', 'en', langCode == 'en'),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: 84,
                      height: 84,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.ocean600.withValues(alpha: 0.2),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Image.asset('assets/logo.png', fit: BoxFit.contain),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppStrings.t('appName'),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.t('loginSub'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.slate600, fontSize: 13),
                    ),
                    const SizedBox(height: 22),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (_error != null) ...[
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFE4E6),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    _error!,
                                    style: const TextStyle(
                                      color: Color(0xFF9F1239),
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 14),
                              ],
                              TextFormField(
                                controller: _idCtrl,
                                decoration: InputDecoration(
                                  labelText: AppStrings.t('identifier'),
                                  prefixIcon: const Icon(Icons.badge_outlined, color: AppColors.ocean600),
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលអត្តសញ្ញាណ' : null,
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _passCtrl,
                                obscureText: _obscure,
                                decoration: InputDecoration(
                                  labelText: AppStrings.t('password'),
                                  prefixIcon: const Icon(Icons.lock_outline, color: AppColors.ocean600),
                                  suffixIcon: IconButton(
                                    onPressed: () => setState(() => _obscure = !_obscure),
                                    icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                                  ),
                                ),
                                validator: (v) =>
                                    (v == null || v.isEmpty) ? 'សូមបញ្ចូលពាក្យសម្ងាត់' : null,
                              ),
                              const SizedBox(height: 20),
                              ElevatedButton(
                                onPressed: _loading ? null : _submit,
                                child: _loading
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.2,
                                        ),
                                      )
                                    : Text(AppStrings.t('signIn')),
                              ),
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                                  );
                                },
                                child: Text(
                                  AppStrings.t('noAccount'),
                                  style: const TextStyle(
                                    color: AppColors.ocean700,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _langBtn(String label, String code, bool active) {
    return InkWell(
      onTap: () => AppStrings.setLang(code),
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.ocean600 : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : AppColors.slate600,
          ),
        ),
      ),
    );
  }
}
