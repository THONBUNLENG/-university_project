import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../../../constants/app_color.dart';

class MyCoursesScreen extends StatefulWidget {
  const MyCoursesScreen({super.key});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {
  int _selectedSegment = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;


    final Color primaryColor = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF0097A7);
    final Color scaffoldBg = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF5F7F9);
    final Color segmentBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        leading: BackButton(color: AppColor.white),
        title: TextWidget(
          'My Courses',
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 52,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: segmentBg,
                  borderRadius: BorderRadius.circular(10),
                  border: isDark ? Border.all(color: Colors.white10) : null,
                ),
                child: Row(
                  children: [
                    _buildSegment(0, 'Main Course', primaryColor, isDark),
                    _buildSegment(1, 'Extra Course', primaryColor, isDark),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: _selectedSegment == 0
                    ? _buildMainCourses(isDark)
                    : _buildExtraCourses(isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegment(int index, String title, Color primary, bool isDark) {
    final isSelected = _selectedSegment == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedSegment = index),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextWidget(
            title,
            color: isSelected
                ? Colors.white
                : (isDark ? Colors.white70 : primary),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String faculty;
  final String title;
  final String academic;
  final String year;
  final String semester;
  final String degree;
  final String campus;
  final String status;
  final Color statusColor;
  final Color statusTextColor;
  final Color sideBarColor;
  final bool isDark;

  const CourseCard({
    super.key,
    required this.faculty,
    required this.title,
    required this.academic,
    required this.year,
    required this.semester,
    required this.degree,
    required this.campus,
    required this.status,
    required this.statusColor,
    required this.statusTextColor,
    required this.sideBarColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final Color cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color mainText = isDark ? Colors.white : Colors.black;
    final Color subText = isDark ? Colors.white60 : Colors.black87;
    final Color iconColor = isDark
        ? const Color(0xFF00BCD4)
        : const Color(0xFF0097A7);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            Container(width: 6, height: 165, color: sideBarColor),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TextWidget("Faculty :", fontSize: 10, color: subText),
                        const SizedBox(width: 6),
                        Expanded(
                          child: TextWidget(
                            faculty,
                            textAlign: TextAlign.right,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: subText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextWidget(
                      title,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: mainText,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        TextWidget("Academic :", fontSize: 10, color: subText),
                        const SizedBox(width: 4),
                        TextWidget(academic, fontSize: 10, color: subText),
                        const Spacer(),
                        TextWidget("Year :", fontSize: 10, color: subText),
                        TextWidget(year, fontSize: 10, color: subText),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Icon(Icons.school, size: 18, color: iconColor),
                        const SizedBox(width: 8),
                        Expanded(child: TextWidget(degree, color: mainText)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 18, color: iconColor),
                        const SizedBox(width: 8),
                        Expanded(child: TextWidget(campus, color: mainText)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? statusColor.withValues(alpha: 0.2)
                                : statusColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextWidget(
                            status,
                            color: isDark ? Colors.white : statusTextColor,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


List<Widget> _buildMainCourses(bool isDark) {
  return [
    CourseCard(
      faculty: 'Information Technology and Sciences',
      title: 'Computer Networking and Cyber Security',
      academic: '2024-2025',
      year: '1',
      semester: '2',
      degree: "Bachelor's Degree",
      campus: 'Campus 1 Tuol Sleng',
      status: 'Completed',
      statusColor: const Color(0xFFE1ECFF),
      statusTextColor: const Color(0xFF2979FF),
      sideBarColor: const Color(0xFFD4AF37),
      isDark: isDark,
    ),
    CourseCard(
      faculty: 'Digital Economy',
      title: 'E-Commerce and Fintech Solutions',
      academic: '2024-2025',
      year: '2',
      semester: '1',
      degree: "Bachelor's Degree",
      campus: 'Campus 1 Tuol Sleng',
      status: 'Ongoing',
      statusColor: const Color(0xFFFFF9C4), // Soft Yellow
      statusTextColor: const Color(0xFFFBC02D),
      sideBarColor: const Color(0xFF008996),
      isDark: isDark,
    ),
    CourseCard(
      faculty: 'Business Administration',
      title: 'Financial Management',
      academic: '2024-2025',
      year: '2',
      semester: '2',
      degree: "Bachelor's Degree",
      campus: 'Campus 2 Chom Chao',
      status: 'Incomplete',
      statusColor: const Color(0xFFFFEBEE), // Soft Red
      statusTextColor: const Color(0xFFD32F2F),
      sideBarColor: const Color(0xFFE53935),
      isDark: isDark,
    ),
    CourseCard(
      faculty: 'Civil Engineering',
      title: 'Structural Design & Materials',
      academic: '2024-2025',
      year: '3',
      semester: '1',
      degree: "Bachelor's Degree",
      campus: 'Campus 1 Tuol Sleng',
      status: 'Enrolled',
      statusColor: const Color(0xFFE0F2F1), // Soft Teal
      statusTextColor: const Color(0xFF00796B),
      sideBarColor: const Color(0xFF2E7D32),
      isDark: isDark,
    ),
    CourseCard(
      faculty: 'Law',
      title: 'International Business Law',
      academic: '2024-2025',
      year: '1',
      semester: '2',
      degree: "Bachelor's Degree",
      campus: 'Campus 2 Chom Chao',
      status: 'Pending',
      statusColor: const Color(0xFFF3E5F5), // Soft Purple
      statusTextColor: const Color(0xFF7B1FA2),
      sideBarColor: const Color(0xFF1A237E),
      isDark: isDark,
    ),
  ];
}

List<Widget> _buildExtraCourses(bool isDark) {
  return [
    CourseCard(
      faculty: 'Intensive Course',
      title: 'English Intensive Course',
      academic: '2024-2025',
      year: '1',
      semester: '2',
      degree: 'English Proficiency',
      campus: 'Campus 1 Tuol Sleng',
      status: 'Graduated',
      statusColor: const Color(0xFFDDF4E7),
      statusTextColor: const Color(0xFF31B66A),
      sideBarColor: const Color(0xFF00B869),
      isDark: isDark,
    ),
    CourseCard(
      faculty: 'Language Center',
      title: 'Chinese HSK Level 4',
      academic: '2024-2025',
      year: '2',
      semester: '1',
      degree: 'HSK Certification',
      campus: 'Campus 1 Tuol Sleng',
      status: 'Repeat Subject',
      statusColor: const Color(0xFFE1ECFF),
      statusTextColor: const Color(0xFF2979FF),
      sideBarColor: const Color(0xFFC62828),
      isDark: isDark,
    ),
  ];
}
