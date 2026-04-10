import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:school_app/setting/change_language_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:share_plus/share_plus.dart';

import '../../constants/app_color.dart';
import '../../constants/string_extension.dart';
import '../../light_dark_theme/theme.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool _isNotificationOn = true;
  final FlutterLocalization _localization = FlutterLocalization.instance;

  @override
  void initState() {
    super.initState();

    _localization.onTranslatedLanguage = (locale) {
      if (mounted) setState(() {});
    };
  }

  @override
  void dispose() {
    _localization.onTranslatedLanguage = null;
    super.dispose();
  }

  void _showQRDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: const BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: TextWidget(
                "BELTEI IU APP",
                textAlign: TextAlign.center,
                color: AppColor.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Image.asset(
                          'assets/icon/qr_code.png',
                          width: 200,
                          height: 200,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 40,
                          height: 40,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextWidget(
                    "Scan to Download",
                    fontSize: 16,
                    color: isDark ? Colors.white60 : Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color scaffoldBgColor = isDark
        ? const Color(0xFF0F1115)
        : const Color(0xFFFBFBFB);

    final Color sectionColor = isDark ? AppColor.surfaceColor : Colors.white;

    final Color textColor = isDark ? Colors.white : AppColor.primaryColor;

    final Color dividerColor = isDark ? Colors.white10 : Colors.grey.shade100;

    return Scaffold(
      backgroundColor: scaffoldBgColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        title: TextWidget(
          ('more'.tr),
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
          fontSize: 18,
          letterSpacing: 1.2,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildSection(sectionColor, isDark, [
              _buildMenuTile(
                Icons.info_outline_rounded,
                'about_app',
                AppColor.accentGold,
                textColor,
                dividerColor,
                () {},
              ),
              // _buildMenuTile(
              //   Icons.auto_awesome_outlined,
              //   'faq',
              //   AppColor.accentGold,
              //   textColor,
              //   dividerColor,
              //   () {},
              // ),
              _buildMenuTile(
                Icons.menu_book_rounded,
                'how_to_use',
                AppColor.accentGold,
                textColor,
                dividerColor,
                () {},
              ),
              _buildMenuTile(
                Icons.verified_user_outlined,
                'terms_conditions',
                AppColor.accentGold,
                textColor,
                dividerColor,
                () {},
                isLast: true,
              ),
              _buildMenuTile(
                Icons.translate_rounded,
                'change_language',
                AppColor.accentGold,
                textColor,
                dividerColor,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ChangeLanguageScreen(),
                    ),
                  );
                },
              ),
            ]),

            _buildSection(sectionColor, isDark, [
              _buildToggleTile(
                _isNotificationOn
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_off_rounded,
                'notification',
                _isNotificationOn,
                AppColor.accentGold,
                textColor,
                dividerColor,
                (val) => setState(() => _isNotificationOn = val),
              ),
              _buildToggleTile(
                isDark ? Icons.nightlight_round : Icons.wb_sunny_rounded,
                'dark_mode',
                isDark,
                isDark ? Colors.orangeAccent : AppColor.accentGold,
                textColor,
                dividerColor,
                (val) {
                  final newMode = val ? ThemeMode.dark : ThemeMode.light;
                  TAppTheme.toggleTheme(newMode);
                },
                subTitle: isDark ? ("switch_light") : ("switch_dark"),
                isLast: true,
              ),
              _buildMenuTile(
                null,
                'share_app',
                AppColor.accentGold,
                textColor,
                dividerColor,
                () async {
                  const String playStoreLink =
                      'https://play.google.com/store/apps/details?id=com.nju.app';
                  String shareTitle = 'share_title'.tr;
                  await SharePlus.instance.share(
                    ShareParams(
                      text: '$shareTitle\n$playStoreLink',
                      subject: 'BELTEL UNIVERSITY',
                    ),
                  );
                  if (!mounted) return;
                },
                leadingWidget: Container(
                  padding: const EdgeInsets.all(6),

                  decoration: BoxDecoration(
                    color: AppColor.accentGold.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.share_rounded,
                    color: AppColor.accentGold,
                    size: 18,
                  ),
                ),
              ),
              _buildMenuTile(
                Icons.qr_code_scanner_rounded,
                'qr_code',
                AppColor.accentGold,
                textColor,
                dividerColor,
                () => _showQRDialog(context),
                isLast: true,
              ),
            ]),
            const SizedBox(height: 25),
            TextWidget(
              "BELTEL UNIVERSITY STUDENT APP",
              color: Colors.grey,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
            const SizedBox(height: 6),
            TextWidget(
              "Version 1.0.2",
              color: isDark ? Colors.white24 : Colors.grey,
              fontSize: 11,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(Color color, bool isDark, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.04),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildMenuTile(
    IconData? icon,
    String titleKey,
    Color iconColor,
    Color textColor,
    Color divColor,
    VoidCallback onTap, {
    bool isLast = false,
    Widget? leadingWidget,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          leading:
              leadingWidget ??
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: icon != null
                    ? Icon(icon, color: iconColor, size: 20)
                    : const SizedBox.shrink(),
              ),
          title: TextWidget(
            titleKey.tr,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
          trailing: Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: textColor.withValues(alpha: 0.2),
          ),
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
        ),
        if (!isLast) Divider(height: 1, color: divColor, indent: 64),
      ],
    );
  }

  Widget _buildToggleTile(
    IconData icon,
    String titleKey,
    bool value,
    Color iconColor,
    Color textColor,
    Color divColor,
    Function(bool) onChanged, {
    String? subTitle,
    bool isLast = false,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: value ? iconColor : Colors.grey.shade400,
              size: 20,
            ),
          ),
          title: TextWidget(
            titleKey.tr,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
          subtitle: subTitle != null
              ? TextWidget(
                  subTitle.tr,
                  fontSize: 11,
                  color: textColor.withValues(alpha: 0.5),
                )
              : null,
          trailing: Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColor.accentGold,
            activeTrackColor: AppColor.accentGold.withValues(alpha: 0.3),
          ),
        ),
        if (!isLast) Divider(height: 1, color: divColor, indent: 64),
      ],
    );
  }
}
