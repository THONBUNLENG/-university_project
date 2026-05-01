import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'science_subject.dart';
import ' class_schedule/class_schedule.dart';

class LecturerProfileScreen extends StatelessWidget {
  final Color roleColor;

  const LecturerProfileScreen({super.key, required this.roleColor});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color sectionHeaderColor = isDark ? Colors.white : Colors.black;

    return Column(
      children: [
        const SizedBox(height: 10),
        _buildCurrentClass(isDark),
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'CLASS MANAGEMENT',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: sectionHeaderColor, // Dynamic color
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        LayoutBuilder(
          builder: (context, constraints) {
            double spacing = 15;
            double itemWidth = (constraints.maxWidth - spacing) / 2;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                _menuItem(
                  context: context,
                  width: itemWidth,
                  icon: Icons.person_add_alt_1_outlined,
                  title: 'Student Attendance',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ScienceSubject(),
                    ),
                  ),
                ),
                _menuItem(
                  context: context,
                  width: itemWidth,
                  icon: Icons.calendar_today_outlined,
                  title: 'Class Schedule',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ClassScheduleScreen(),
                    ),
                  ),
                ),
                _menuItem(
                  context: context,
                  width: itemWidth,
                  icon: Icons.security_outlined,
                  title: 'Change Password',
                  onTap: () => _showChangePasswordModal(context),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget _buildCurrentClass(bool isDark) {
    final Color topColor = isDark
        ? roleColor.withValues(alpha: 0.9)
        : roleColor;
    final Color bottomColor = isDark
        ? roleColor.withValues(alpha: 0.7)
        : roleColor.withValues(alpha: 0.8);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [topColor, bottomColor]),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
        TextWidget(
            'CURRENT CLASS',
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
          ),
          const SizedBox(height: 10),
          Divider(color: Colors.white.withValues(alpha: 0.3), thickness: 1),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoItem(Icons.book_outlined, 'Subject', 'E-Commerce'),
              _infoItem(Icons.access_time, 'Time', '5:30 - 8:30 pm'),
              _infoItem(Icons.wb_sunny_outlined, 'Shift', 'Evening'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white.withValues(alpha: 0.7), size: 16),
            const SizedBox(width: 5),
            TextWidget(
              label,
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ],
        ),
        const SizedBox(height: 6),
        TextWidget(
          value,
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ],
    );
  }

  Widget _menuItem({
    required BuildContext context,
    required double width,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: width,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: roleColor.withValues(alpha: isDark ? 0.2 : 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: roleColor, size: 30),
              ),
              const SizedBox(height: 15),
              TextWidget(
                title,
                textAlign: TextAlign.center,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showChangePasswordModal(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final modalColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: modalColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 25,
          right: 25,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              'Change Password',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 25),
            _textField(context, 'Old Password', Icons.lock_outline_rounded),
            _textField(context, 'New Password', Icons.vpn_key_outlined),
            _textField(context, 'Confirm Password', Icons.check_circle_outline),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: roleColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Update Password',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(BuildContext context, String label, IconData icon) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        obscureText: true,
        style: TextStyle(color: isDark ? Colors.white : Colors.black),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: isDark ? Colors.white70 : Colors.black54,
          ),
          prefixIcon: Icon(icon, color: roleColor.withValues(alpha: 0.7)),
          filled: true,
          fillColor: isDark ? Colors.black12 : Colors.grey[50],
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: isDark ? Colors.white10 : Colors.grey.shade200,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: roleColor, width: 1.5),
          ),
        ),
      ),
    );
  }
}
