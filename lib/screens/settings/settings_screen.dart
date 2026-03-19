import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../theme/app_colors.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _userName = '';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? 'User';
    });
  }

  Future<void> _signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_name');
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final initial = _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: const Text('الإعدادات'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _userName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Text(
                      'وضع محلي / Local Mode',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.chevron_right, color: AppColors.textLight),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Settings Groups
          _SettingsGroup(
            title: 'عام / General',
            items: [
              _SettingsItem(
                icon: Icons.language,
                title: 'اللغة / Language',
                subtitle: 'العربية',
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.attach_money,
                title: 'العملة / Currency',
                subtitle: 'USD (\$)',
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.calendar_month,
                title: 'بداية الشهر / Month Start',
                subtitle: '1',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsGroup(
            title: 'الأسرة / Household',
            items: [
              _SettingsItem(
                icon: Icons.group,
                title: 'إدارة الأعضاء / Members',
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.person_add,
                title: 'دعوة عضو / Invite',
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.account_balance_wallet,
                title: 'رصيد الشهر السابق / Previous Balance',
                subtitle: '\$1,000',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsGroup(
            title: 'الإشعارات / Notifications',
            items: [
              _SettingsItem(
                icon: Icons.notifications,
                title: 'تنبيهات المصروفات / Expense Alerts',
                trailing: Switch(
                  value: true,
                  onChanged: (_) {},
                  activeColor: AppColors.primary,
                ),
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.warning,
                title: 'تنبيه تجاوز الميزانية / Budget Alerts',
                trailing: Switch(
                  value: true,
                  onChanged: (_) {},
                  activeColor: AppColors.primary,
                ),
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SettingsGroup(
            title: 'البيانات / Data',
            items: [
              _SettingsItem(
                icon: Icons.download,
                title: 'تصدير البيانات / Export Data',
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.backup,
                title: 'نسخ احتياطي / Backup',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Sign Out
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: ListTile(
              leading: const Icon(Icons.logout, color: AppColors.expenses),
              title: const Text(
                'تسجيل الخروج / Sign Out',
                style: TextStyle(
                  color: AppColors.expenses,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: _signOut,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final String title;
  final List<_SettingsItem> items;

  const _SettingsGroup({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, right: 4),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final idx = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  item,
                  if (idx < items.length - 1)
                    const Divider(height: 1, indent: 56),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(
        title,
        style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
            )
          : null,
      trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textLight, size: 20),
      onTap: onTap,
      dense: true,
    );
  }
}
