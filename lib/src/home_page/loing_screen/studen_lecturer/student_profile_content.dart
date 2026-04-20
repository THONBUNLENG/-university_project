import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/lecturer/class_schedule.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/attendance/attendance.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/exam/exam_screen.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/leave/leave_screen.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/result/result_screen.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/survey/survey_screen.dart';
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
            _buildMenuCard(Icons.person_add_alt_1, 'Attendance',(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>AttendanceDetailScreen()));
            }),
            _buildMenuCard(Icons.description_outlined, 'Leave',(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LeaveScreen()));
            }),
            _buildMenuCard(Icons.calendar_month, 'Schedule',(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ScheduleScreen()));
            }),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildMenuCard(Icons.alarm, 'Exam',(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ExamScreen()));
            }),
            _buildMenuCard(Icons.fact_check_outlined, 'Result',(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultScreen()));
            }),
            _buildMenuCard(Icons.poll_outlined, 'Survey',(){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SurveyScreen()));
            }),
          ],
        ),
      ],
    );
  }
  Widget _buildMenuCard(IconData icon, String title,VoidCallback onTap) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: roleColor, size: 28),
                const SizedBox(height: 8),
                TextWidget(
                  title,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}