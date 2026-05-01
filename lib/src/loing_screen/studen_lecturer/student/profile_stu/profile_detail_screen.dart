import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../../../widget_cus/show_dialog.dart';
import '../../../../auth/auth_service.dart';
import '../../lecturer/change_password.dart';
import 'my_courses_screen.dart';
import 'my_profile_screen.dart';

class ProfileStudentScreen extends StatefulWidget {
  final VoidCallback onLogout;
  final VoidCallback? onRefreshAuth;

  const ProfileStudentScreen({
    super.key,
    required this.onLogout,
    this.onRefreshAuth,
  });

  @override
  State<ProfileStudentScreen> createState() => _ProfileStudentScreenState();
}

class _ProfileStudentScreenState extends State<ProfileStudentScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color tealTheme = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);
    final Color scaffoldBg = isDark ? const Color(0xFF121212) : Colors.white;
    final Color itemTextColor = isDark ? Colors.white : Colors.black87;
    final Color dividerColor = isDark
        ? Colors.white10
        : const Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 40),
            decoration: BoxDecoration(color: tealTheme),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white10 : Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: CachedNetworkImage(
                    imageUrl:
                        "https://st.depositphotos.com/1597387/1984/i/450/depositphotos_19841901-stock-photo-asian-young-business-man-close.jpg",
                    imageBuilder: (context, imageProvider) => CircleAvatar(
                      radius: 50,
                      backgroundImage: imageProvider,
                    ),
                    placeholder: (context, url) => CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white24,
                      child: CircularProgressIndicator(color: tealTheme),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
             TextWidget(
                  "Mon Phanith",
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 5),
                TextWidget(
                  "ID Card : 00000001",
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 14,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildListTile(
                  icon: Icons.person_outline_rounded,
                  title: "My Profile",
                  isDark: isDark,
                  itemTextColor: itemTextColor,
                  dividerColor: dividerColor,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyProfileStudentScreen(),
                    ),
                  ),
                ),
                _buildListTile(
                  icon: Icons.school_outlined,
                  title: "My Courses",
                  isDark: isDark,
                  itemTextColor: itemTextColor,
                  dividerColor: dividerColor,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyCoursesScreen(),
                    ),
                  ),
                ),
                _buildListTile(
                  icon: Icons.verified_user_outlined,
                  title: "Change PIN",
                  isDark: isDark,
                  itemTextColor: itemTextColor,
                  dividerColor: dividerColor,
                  onTap: () {},
                ),
                _buildListTile(
                  icon: Icons.lock_outline_rounded,
                  title: "Change Password",
                  isDark: isDark,
                  itemTextColor: itemTextColor,
                  dividerColor: dividerColor,
                  onTap: () => changePassword(context),
                ),
                _buildListTile(
                  icon: Icons.logout_rounded,
                  title: "Log Out",
                  color: Colors.redAccent,
                  isDark: isDark,
                  itemTextColor: Colors.redAccent,
                  dividerColor: dividerColor,
                  onTap: () => _showLogoutDialog(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildListTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required bool isDark,
    required Color itemTextColor,
    required Color dividerColor,
    Color color = const Color(0xFF008996),
    bool showTrailing = true,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Icon(
            icon,
            color: isDark && color != Colors.redAccent
                ? Colors.tealAccent
                : color,
            size: 28,
          ),
          title: TextWidget(
            title,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: itemTextColor,
          ),
          trailing: showTrailing
              ? Icon(
                  Icons.chevron_right,
                  color: isDark ? Colors.white24 : Colors.grey,
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 5,
          ),
        ),
        Divider(height: 1, indent: 25, endIndent: 25, color: dividerColor),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatusDialog(
        title: "LOG OUT",
        message: "Are you sure you want to log out of your account?",
        btn1Text: "Cancel",
        btn2Text: "Log Out",
        iconColor: Colors.redAccent,
        onBtn1Pressed: () => Navigator.pop(context),
        btn2Color: Colors.redAccent,
        onBtn2Pressed: () async {
          await AuthService.logout();
          if (mounted) {
            Navigator.pop(context);
            widget.onLogout();
            if (widget.onRefreshAuth != null) {
              widget.onRefreshAuth!();
            }
          }
        },
      ),
    );
  }
}
