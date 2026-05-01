import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'attendance/attendance_screen.dart';
import 'leave_request/leave_request_page.dart';

class StudentProfileContent extends StatelessWidget {
  final Color roleColor;

  const StudentProfileContent({super.key, required this.roleColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildMenuCard(context, Icons.person_add_alt_1, 'Attendance', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AttendanceStudentScreen(),
                ),
              );
            }),
            _buildMenuCard(context, Icons.description_outlined, 'Leave', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LeaveRequestScreen(),
                ),
              );
            }),
            _buildMenuCard(context, Icons.calendar_month, 'Schedule', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmptyStatePage(title: 'Schedule'),
                ),
              );
            }),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildMenuCard(context, Icons.alarm, 'Exam', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmptyStatePage(title: 'Exam'),
                ),
              );
            }),
            _buildMenuCard(context, Icons.fact_check_outlined, 'Result', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmptyStatePage(title: 'Result'),
                ),
              );
            }),
            _buildMenuCard(context, Icons.poll_outlined, 'Survey', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmptyStatePage(title: 'Survey'),
                ),
              );
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final shadowColor = isDark
        ? Colors.black.withValues(alpha: 0.3)
        : Colors.black.withValues(alpha: 0.08);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Material(
            color: cardColor,
            borderRadius: BorderRadius.circular(15),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 8,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: const Color(0xFF008996), size: 32),
                    const SizedBox(height: 12),
                    TextWidget(title),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EmptyStatePage extends StatelessWidget {
  final String title;

  const EmptyStatePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading :BackButton(color:Colors.white,),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00737E), Color(0xFF008996)],
            ),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/not-found.json',
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            TextWidget(
              "No data available for $title",
              color: Colors.grey,
              fontSize: 16,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
