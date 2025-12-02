import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ety/core/routes/navigations.dart';
import 'package:se7ety/core/routes/routes.dart';
import 'package:se7ety/features/settings/presentation/cubit/settings_cubit.dart';

import 'account_settings_screen.dart';

class SettingsScreen extends StatelessWidget {
  static const routeName = '/settings';
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SettingsCubit(),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('الإعدادات'),
            centerTitle: true,
            elevation: 0,
            backgroundColor: const Color(0xFF0097A7),
          ),
          body: const _SettingsList(),
        ),
      ),
    );
  }
}

class _SettingsList extends StatelessWidget {
  const _SettingsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          const SizedBox(height: 8),
          _buildTile(
            context,
            title: 'إعدادات الحساب',
            icon: Icons.person_outline,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<SettingsCubit>(),
                    child: const AccountSettingsScreen(),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          _buildTile(
            context,
            title: 'كلمة السر',
            icon: Icons.lock_outline,
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _buildTile(
            context,
            title: 'إعدادات الإشعارات',
            icon: Icons.notifications_none,
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _buildTile(
            context,
            title: 'الخصوصية',
            icon: Icons.privacy_tip_outlined,
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _buildTile(
            context,
            title: 'المساعدة والدعم',
            icon: Icons.help_outline,
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _buildTile(
            context,
            title: 'دعوة صديق',
            icon: Icons.person_add_alt_1_outlined,
            onTap: () {},
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD9534F),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                FirebaseAuth.instance.signOut();
                pushWithReplacement(context, Routes.welcome);
              },
              child: const Text('تسجيل خروج', style: TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }

  Widget _buildTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F6F8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
            const Icon(Icons.chevron_left, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
