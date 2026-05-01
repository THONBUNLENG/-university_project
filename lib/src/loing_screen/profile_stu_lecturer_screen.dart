import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/lecturer/lecturer_profile_content.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/lecturer/profile_lecturer/profile_lecturer_screen.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/payment/payment_student.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/profile_stu/profile_detail_screen.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/student_profile_content.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/wallet/pin_entry_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../widget_cus/show_dialog.dart';

import '../auth/auth_service.dart';
import 'notification/notification_screen.dart';

class ProfileStudentLecturerScreen extends StatelessWidget {
  final VoidCallback? onLogout;
  final VoidCallback onRefreshAuth;
  const ProfileStudentLecturerScreen({
    super.key,
    this.onLogout,
    required this.onRefreshAuth,
  });
  Future<Map<String, String>> _getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'id': prefs.getString('userID') ?? '04813',
      'role': prefs.getString('userRole') ?? 'student',
      'name':
          prefs.getString('userName') ??
          (prefs.getString('userRole') == 'lecturer'
              ? 'Heng Chhunlay'
              : 'Mon Phanith'),
    };
  }
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color scaffoldBg = isDark ? const Color(0xFF121212) : Colors.white;
    final Color tealTheme = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);

    return FutureBuilder<Map<String, String>>(
      future: _getUserData(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: scaffoldBg,
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        final userData = snapshot.data!;
        final String userRole = userData['role']!;
        final String userName = userData['name']!;
        final String userID = userData['id']!;
        final bool isStudent = userRole.toLowerCase() == 'student';
        return Scaffold(
          backgroundColor: scaffoldBg,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: tealTheme),
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              _buildProfileAvatar(
                                context,
                                isStudent,
                                isDark,
                                userData,
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextWidget(
                                      userName,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                    TextWidget(
                                      isStudent
                                          ? "Student ID: $userID"
                                          : "Lecturer ID: $userID",
                                      color: Colors.white.withValues(
                                        alpha: 0.9,
                                      ),
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                              ),
                              isStudent
                                  ? _buildNotificationButton(context, tealTheme)
                                  : _buildLogoutButton(context),
                            ],
                          ),
                          const SizedBox(height: 30),

                          if (isStudent)
                            Row(
                              children: [
                                Expanded(
                                  child: _buildActionCard(
                                    context: context,
                                    icon: Icons.monetization_on_outlined,
                                    label: 'Payment',
                                    iconColor: tealTheme,
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const PaymentScreen(),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildActionCard(
                                    context: context,
                                    icon: Icons.account_balance_wallet_rounded,
                                    label: 'Wallet',
                                    iconColor: tealTheme,
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const PinEntryScreen(),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          if (isStudent) const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: isStudent
                      ? StudentProfileContent(roleColor: tealTheme)
                      : LecturerProfileScreen(roleColor: tealTheme),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileAvatar(
    BuildContext context,
    bool isStudent,
    bool isDark,
    Map<String, String> userData,
  ) {
    String imgUrl = isStudent
        ? "https://st.depositphotos.com/1597387/1984/i/450/depositphotos_19841901-stock-photo-asian-young-business-man-close.jpg"
        : "https://t4.ftcdn.net/jpg/03/00/51/87/360_F_300518712_X85rS4r7D9oH6sV8A0u1p1n7lA5R9oGj.jpg";

    return GestureDetector(
      onTap: () {
        if (isStudent) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileStudentScreen(
                onLogout: () async {
                  Navigator.pop(context);
                  onRefreshAuth();
                },
              ),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProfileLecturerScreen(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isDark ? Colors.white24 : Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: CachedNetworkImage(
          imageUrl: imgUrl,
          imageBuilder: (context, imageProvider) =>
              CircleAvatar(radius: 35, backgroundImage: imageProvider),
          placeholder: (context, url) => CircleAvatar(
            radius: 35,
            backgroundColor: isDark ? Colors.white10 : Colors.white24,
            child: const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            ),
          ),
          errorWidget: (context, url, error) => CircleAvatar(
            radius: 35,
            backgroundColor: isDark ? Colors.grey[800] : Colors.grey[300],
            child: Icon(
              Icons.person,
              color: isDark ? Colors.white54 : Colors.white,
              size: 35,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withValues(alpha: isDark ? 0.1 : 0.3),
              width: 1.5,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              child: Container(
                height: 80,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: isDark
                          ? Colors.white.withValues(alpha: 0.8)
                          : Colors.white,
                      child: Icon(icon, color: iconColor, size: 24),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: TextWidget(
                        label,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationButton(BuildContext context, Color theme) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const NotificationScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.notifications_none_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _showLogoutDialog(context),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.logout_rounded,
          color: Colors.redAccent,
          size: 24,
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatusDialog(
        title: "LOG OUT",
        message: "Are you sure you want to log out of your account?",
        btn1Text: "Cancel",
        btn2Text: "Log Out",
        iconColor: Colors.redAccent,
        onBtn1Pressed: () => Navigator.pop(dialogContext),
        btn2Color: Colors.redAccent,
        onBtn2Pressed: () async {
          await AuthService.logout();
          if (context.mounted) {
            Navigator.pop(dialogContext);
          }
          if (onLogout != null) {
            onLogout!();
          }

          onRefreshAuth();
        },
      ),
    );
  }
}
