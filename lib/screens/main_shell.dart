// OWNER: ខី វណ្ណារ៉ុង ONLY — MainShell with Center (+) FAB for Instant QR Scan
import 'package:flutter/material.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import 'device_status_screen.dart';
import 'home_screen.dart';
import 'join_class_screen.dart';
import 'profile_card_screen.dart';
import 'qr_checkin_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    JoinClassScreen(),
    DeviceStatusScreen(),
    ProfileCardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: AppStrings.lang,
      builder: (context, _, _) {
        return Scaffold(
          body: IndexedStack(index: _index, children: _pages),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          floatingActionButton: FloatingActionButton(
            heroTag: 'scan_qr_fab',
            backgroundColor: AppColors.ocean600,
            foregroundColor: Colors.white,
            elevation: 6,
            shape: const CircleBorder(),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QrCheckInScreen()),
              );
            },
            child: const Icon(Icons.add, size: 34),
          ),
          bottomNavigationBar: BottomAppBar(
            shape: const CircularNotchedRectangle(),
            notchMargin: 8,
            color: Colors.white,
            elevation: 10,
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Expanded(child: _tabBtn(0, Icons.home_rounded, AppStrings.t('tabHome'))),
                Expanded(child: _tabBtn(1, Icons.class_rounded, AppStrings.t('tabJoin'))),
                const SizedBox(width: 56),
                Expanded(child: _tabBtn(2, Icons.phone_android_rounded, AppStrings.t('tabDevice'))),
                Expanded(child: _tabBtn(3, Icons.person_rounded, AppStrings.t('tabProfile'))),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _tabBtn(int idx, IconData icon, String label) {
    final active = _index == idx;
    final color = active ? AppColors.ocean600 : AppColors.slate600;
    return InkWell(
      onTap: () => setState(() => _index = idx),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
