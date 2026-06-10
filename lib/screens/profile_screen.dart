import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import 'language_selection_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsOn = true;
  bool _realTimeOn = true;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile card
            _ProfileCard()
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.1),
            const SizedBox(height: 20),

            // Language
            _SectionCard(
              title: 'Language',
              children: [
                _LanguageTile(
                  label: 'English',
                  selected: _selectedLanguage == 'English',
                  onTap: () => setState(() => _selectedLanguage = 'English'),
                ),
                _LanguageTile(
                  label: 'සිංහල',
                  selected: _selectedLanguage == 'Sinhala',
                  onTap: () => setState(() => _selectedLanguage = 'Sinhala'),
                ),
                _LanguageTile(
                  label: 'தமிழ்',
                  selected: _selectedLanguage == 'Tamil',
                  onTap: () => setState(() => _selectedLanguage = 'Tamil'),
                ),
              ],
            ).animate(delay: 80.ms).fadeIn(duration: 350.ms),
            const SizedBox(height: 14),

            // Notifications
            _SectionCard(
              title: 'Notifications',
              children: [
                _SwitchTile(
                  icon: Icons.notifications_outlined,
                  label: 'Push Notifications',
                  sub: 'Delay alerts, service updates',
                  value: _notificationsOn,
                  onChanged: (v) => setState(() => _notificationsOn = v),
                ),
                _SwitchTile(
                  icon: Icons.wifi_tethering_rounded,
                  label: 'Real-Time Tracking',
                  sub: 'Live bus/train positions',
                  value: _realTimeOn,
                  onChanged: (v) => setState(() => _realTimeOn = v),
                ),
              ],
            ).animate(delay: 140.ms).fadeIn(duration: 350.ms),
            const SizedBox(height: 14),

            // App info
            _SectionCard(
              title: 'About',
              children: [
                _InfoTile(
                    icon: Icons.info_outline_rounded,
                    label: 'App Version',
                    trailing: 'v1.0.0'),
                _InfoTile(
                    icon: Icons.shield_outlined,
                    label: 'Privacy Policy',
                    trailing: null,
                    onTap: () {}),
                _InfoTile(
                    icon: Icons.description_outlined,
                    label: 'Terms of Service',
                    trailing: null,
                    onTap: () {}),
                _InfoTile(
                    icon: Icons.star_border_rounded,
                    label: 'Rate Go Lanka',
                    trailing: null,
                    onTap: () {}),
              ],
            ).animate(delay: 200.ms).fadeIn(duration: 350.ms),
            const SizedBox(height: 14),

            // Transport info cards
            _SectionCard(
              title: 'Sri Lanka Transport',
              children: [
                _InfoTile(
                  icon: Icons.directions_bus_rounded,
                  label: 'SLTB Bus Service',
                  sub: 'Sri Lanka Transport Board',
                  trailing: null,
                  iconColor: AppColors.busBlue,
                ),
                _InfoTile(
                  icon: Icons.train_rounded,
                  label: 'Sri Lanka Railways',
                  sub: 'National rail network',
                  trailing: null,
                  iconColor: AppColors.trainGreen,
                ),
              ],
            ).animate(delay: 260.ms).fadeIn(duration: 350.ms),
            const SizedBox(height: 14),

            // Sign out
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (_) => const LanguageSelectionScreen()),
                  (_) => false,
                ),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Change Language / Sign Out'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.delayRed,
                  side: const BorderSide(color: AppColors.delayRed),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ).animate(delay: 320.ms).fadeIn(duration: 350.ms),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_rounded,
                color: Colors.white, size: 36),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Commuter',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('Colombo, Sri Lanka',
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                SizedBox(height: 8),
                Row(
                  children: [
                    _StatBadge(label: '12', sub: 'Routes'),
                    SizedBox(width: 14),
                    _StatBadge(label: '4', sub: 'Saved'),
                    SizedBox(width: 14),
                    _StatBadge(label: '28', sub: 'Trips'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final String sub;
  const _StatBadge({required this.label, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800)),
        Text(sub,
            style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SectionCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.5)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            children: children
                .asMap()
                .entries
                .map((e) => Column(
                      children: [
                        e.value,
                        if (e.key < children.length - 1)
                          const Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: AppColors.cardBorder),
                      ],
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _LanguageTile(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primaryLight
              : AppColors.background,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.language_rounded,
            size: 18,
            color: selected ? AppColors.primary : AppColors.textSecondary),
      ),
      title: Text(label,
          style: TextStyle(
              fontSize: 15,
              fontWeight:
                  selected ? FontWeight.w700 : FontWeight.w500)),
      trailing: selected
          ? const Icon(Icons.check_circle_rounded,
              color: AppColors.primary, size: 22)
          : null,
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _SwitchTile(
      {required this.icon,
      required this.label,
      required this.sub,
      required this.value,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: AppColors.primary),
      ),
      title: Text(label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
      subtitle:
          Text(sub, style: const TextStyle(fontSize: 12)),
      trailing: Switch.adaptive(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? sub;
  final String? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;
  const _InfoTile(
      {required this.icon,
      required this.label,
      this.sub,
      this.trailing,
      this.onTap,
      this.iconColor});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: (iconColor ?? AppColors.primary).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon,
            size: 18, color: iconColor ?? AppColors.primary),
      ),
      title: Text(label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: sub != null
          ? Text(sub!, style: const TextStyle(fontSize: 12))
          : null,
      trailing: trailing != null
          ? Text(trailing!,
              style: const TextStyle(
                  fontSize: 13, color: AppColors.textSecondary))
          : onTap != null
              ? const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textSecondary, size: 20)
              : null,
    );
  }
}
