import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/lecturer/attendance_student/attendance.dart';
import 'package:school_app/widget_cus/text_widget.dart';


class ScienceSubject extends StatelessWidget {
  const ScienceSubject({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: TextWidget('Student Attendance', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildMajorCard(context,'Software Engineering', 'Year : 2 | Semester : 2', Colors.orange,(){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> AttendanceScreen()));
                }),
                const SizedBox(height: 12),
                _buildMajorCard(context,'Finances and Banking', 'Year : 2 | Semester : 1', Colors.redAccent,(){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> AttendanceScreen()));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF4A949C).withValues(alpha: 0.2),
            child: const Icon(Icons.school, color: Colors.green),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget('Choose Major', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextWidget('Select your major to continue.', style: TextStyle(color: Colors.grey[600])),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMajorCard(BuildContext context,String title, String subtitle, Color accentColor,VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(width: 5, decoration: BoxDecoration(color: accentColor, borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)))),
              Expanded(
                child: ListTile(
                  title: TextWidget(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: TextWidget(subtitle, style: const TextStyle(fontSize: 12)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}