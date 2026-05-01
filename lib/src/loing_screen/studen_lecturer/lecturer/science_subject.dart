import 'package:flutter/material.dart';
import 'package:school_app/constants/app_color.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import 'attendance_student/attendance_fb.dart';
import 'attendance_student/attendance_se.dart';

class ScienceSubject extends StatelessWidget {
  const ScienceSubject({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color scaffoldBg = isDark ? const Color(0xFF121212) : Colors.white;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        title: TextWidget(
          'Student Attendance',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColor.backgroundColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildMajorCard(
                  context,
                  'Software Engineering',
                  'Year : 2 | Semester : 2',
                  Colors.orange,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AttendanceScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildMajorCard(
                  context,
                  'Finances and Banking',
                  'Year : 2 | Semester : 1',
                  Colors.redAccent,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AttendanceFbScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(
              0xFF4A949C,
            ).withValues(alpha: isDark ? 0.3 : 0.2),
            child: Icon(
              Icons.school,
              color: isDark ? Colors.tealAccent : Colors.green,
            ),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                'Choose Major',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              TextWidget(
                'Select your major to continue.',
                color: isDark ? Colors.white70 : Colors.grey[600],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMajorCard(
    BuildContext context,
    String title,
    String subtitle,
    Color accentColor,
    VoidCallback? onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 5,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                ),
              ),
              Expanded(
                child: ListTile(
                  title: TextWidget(
                    title,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  subtitle: TextWidget(
                    subtitle,
                    fontSize: 12,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: isDark ? Colors.white24 : Colors.grey[300],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
