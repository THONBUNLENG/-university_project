import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/lecturer/attendance_student/attendance.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class StudentProfileContent extends StatelessWidget {
  final Color roleColor;
  const StudentProfileContent({super.key, required this.roleColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildMenuCard(Icons.person_add_alt_1, 'Attendance', () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AttendanceScreen()));
            }),
            _buildMenuCard(Icons.description_outlined, 'Leave', () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AttendanceScreen()));
            }),
            _buildMenuCard(Icons.calendar_month, 'Schedule', () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AttendanceScreen()));
            }),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildMenuCard(Icons.alarm, 'Exam', () {
              print("Go to Exam");
            }),
            _buildMenuCard(Icons.fact_check_outlined, 'Result', () {
              print("Go to Result");
            }),
            _buildMenuCard(Icons.poll_outlined, 'Survey', () {
                print("Go to Survey");
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuCard(IconData icon, String title, VoidCallback onTap) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(15),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: roleColor, size: 28),
                  const SizedBox(height: 8),
                  TextWidget(title),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}