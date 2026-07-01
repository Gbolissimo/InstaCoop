import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instacoop/screens/admin/admin_management_screen.dart';
import 'package:instacoop/screens/setting/change_transaction_pin_screen.dart';
import 'package:instacoop/screens/setting/help_center_screen.dart';
import 'package:instacoop/screens/setting/privacy_policy_screen.dart';
import 'package:instacoop/screens/setting/update_password_screen.dart';
import 'package:instacoop/screens/setting/update_profile_picture_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Co-op Design System Constants
  static const primaryColor = Color(0xFF064E3B);
  static const secondaryColor = Color(0xFF022C22);
  static const accentGold = Color(0xFFD4AF37);
  static const fieldFill = Color(0xFFA7F3D0);

  // Application Settings State Variables
  bool _biometricLoginEnabled = true;
  bool _pushNotificationsEnabled = true;
  bool _smsAlertsEnabled = false;

  // Localization State Configuration
  String _selectedLanguage = 'English';

  final List<Map<String, String>> _languages = [
    {'name': 'English', 'native': 'English'},
    {'name': 'Pidgin', 'native': 'Naija'},
    {'name': 'Yoruba', 'native': 'Èdè Yorùbá'},
    {'name': 'Hausa', 'native': 'Harshen Hausa'},
    {'name': 'Igbo', 'native': 'Asụsụ Igbo'},
  ];

  void _showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Language / Èdè',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: secondaryColor),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _languages.length,
                      separatorBuilder: (context, index) => const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (context, index) {
                        final lang = _languages[index];
                        final bool isSelected = _selectedLanguage == lang['name'];

                        return InkWell(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            setModalState(() => _selectedLanguage = lang['name']!);
                            setState(() => _selectedLanguage = lang['name']!);
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lang['name']!,
                                      style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                                        color: isSelected ? primaryColor : secondaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      lang['native']!,
                                      style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                                    ),
                                  ],
                                ),
                                if (isSelected)
                                  const Icon(Icons.check_circle_rounded, color: primaryColor, size: 22)
                                else
                                  Icon(Icons.circle_outlined, color: Colors.grey[300], size: 22),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            'Log Out?',
            style: TextStyle(color: secondaryColor, fontWeight: FontWeight.w800),
          ),
          content: const Text(
            'Are you sure you want to securely close your session? You will need your password or biometrics to log back in.',
            style: TextStyle(color: Colors.black54, fontSize: 14, height: 1.4),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Log Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text(
          'Settings & Security',
          style: TextStyle(color: secondaryColor, fontSize: 18, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            // PROFILE SUMMARY CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey[100]!),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: fieldFill.withOpacity(0.4),
                    child: const Text(
                      'TG',
                      style: TextStyle(color: primaryColor, fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Adegbola Gbolahan',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: secondaryColor),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Tier 3 Verified Account',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey[400]),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UpdateProfilePictureScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit_note_rounded, color: primaryColor, size: 24),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ADDED REGION: LOCALIZATION PREFERENCES
            _buildSectionHeader('LOCALIZATION'),
            _buildSettingsContainer([
              _buildNavigationRow(
                icon: Icons.translate_rounded,
                title: 'Language Preference',
                subtitle: _selectedLanguage, // Dynamically updates text based on language selection
                onTap: _showLanguageBottomSheet,
              ),
            ]),
            const SizedBox(height: 24),

            // SECTION 1: SECURITY PREFERENCES
            _buildSectionHeader('SECURITY SETTINGS'),
            _buildSettingsContainer([
              _buildSwitchRow(
                icon: Icons.fingerprint_rounded,
                title: 'Biometric Authentication',
                subtitle: 'Unlock app with Touch/Face ID',
                value: _biometricLoginEnabled,
                onChanged: (val) => setState(() => _biometricLoginEnabled = val),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _buildNavigationRow(
                icon: Icons.lock_outline_rounded,
                title: 'Change Transaction PIN',
                subtitle: 'Update your 4-digit security PIN',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChangeTransactionPinScreen(),
                    ),
                  );
                },
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _buildNavigationRow(
                icon: Icons.password_rounded,
                title: 'Update Password',
                subtitle: 'Modify your core login credentials',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UpdatePasswordScreen(),
                    ),
                  );
                },
              ),
            ]),
            const SizedBox(height: 24),

            // SECTION 2: NOTIFICATIONS & COMPLIANCE
            _buildSectionHeader('COMMUNICATION ALERTS'),
            _buildSettingsContainer([
              _buildSwitchRow(
                icon: Icons.notifications_none_rounded,
                title: 'Push Notifications',
                subtitle: 'Instant transaction & loan updates',
                value: _pushNotificationsEnabled,
                onChanged: (val) => setState(() => _pushNotificationsEnabled = val),
              ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _buildSwitchRow(
                icon: Icons.sms_outlined,
                title: 'SMS Alerts',
                subtitle: 'Direct notifications via mobile network',
                value: _smsAlertsEnabled,
                onChanged: (val) => setState(() => _smsAlertsEnabled = val),
              ),
            ]),
            const SizedBox(height: 24),

            // SECTION 3: LEGAL & SUPPORT
            _buildSectionHeader('SUPPORT & LEGAL'),
            _buildSettingsContainer([
              _buildNavigationRow(
                icon: Icons.help_outline_rounded,
                title: 'Help Center & Dispute Desk',
                subtitle: 'FAQ answers and ticket logging panels',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HelpCenterScreen(),
                    ),
                  );
                },
              ),
             // const Divider(height: 1, color: Color(0xFFF1F5F9)),
              // _buildNavigationRow(
              //   icon: Icons.gavel_rounded,
              //   title: 'Terms of Service',
              //   subtitle: 'Regulatory guidelines and governance rules',
              //   onTap: () {},
              // ),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              _buildNavigationRow(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                subtitle: 'How data and transaction logs are handled',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PrivacyPolicyScreen(),
                    ),
                  );
                },
              ),
            ]),
            const SizedBox(height: 32),

            // SECTION 4: ADMIN
            _buildSectionHeader('SUPPORT & LEGAL'),
            _buildSettingsContainer([
              _buildNavigationRow(
                icon: Icons.admin_panel_settings_sharp,
                title: 'Admin',
                subtitle: 'Manage your Cooperative Society Account',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AdminManagementScreen(),
                    ),
                  );
                },
              ),
            ]),
            const SizedBox(height: 32),

            // LOGOUT BUTTON ROW
            TextButton.icon(
              onPressed: _showLogoutDialog,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                backgroundColor: const Color(0xFFFEF2F2),
                foregroundColor: Colors.red[700],
              ),
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text(
                'Securely Log Out',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
            ),
            const SizedBox(height: 16),

            // FOOTER APP VERSION METRIC
            Center(
              child: Text(
                'v2.4.1 (Build 2026)',
                style: TextStyle(fontSize: 11, color: Colors.grey[400], fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: Colors.grey[400],
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildSettingsContainer(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildNavigationRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: secondaryColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 11.5, color: Colors.grey[400])),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[300], size: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: secondaryColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: secondaryColor)),
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(fontSize: 11.5, color: Colors.grey[400])),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            activeColor: primaryColor,
            activeTrackColor: fieldFill.withOpacity(0.5),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}