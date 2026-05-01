import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../../constants/app_color.dart';
import '../../../../widget_cus/text_widget.dart';

class AccreditationScreen extends StatelessWidget {
  const AccreditationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color backgroundColor = isDark
        ? const Color(0xFF0F172A)
        : const Color(0xFFF8FAFC);
    final Color cardColor = isDark
        ? Colors.white.withValues(alpha: 0.05)
        : Colors.white.withValues(alpha: 0.7);
    final Color accentGold = const Color(0xFFD4AF37);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(isDark, accentGold),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("Official Certification", accentGold),
                  const SizedBox(height: 16),
                  _buildMainCertificate(cardColor, isDark),
                  const SizedBox(height: 22),
                  _buildSectionTitle("International Honors", accentGold),
                  const SizedBox(height: 8),
                  _buildAwardGrid(cardColor, isDark),

                  Column(
                    children: [
                      _buildBodyText(
                        "1. All buildings and properties of BELTEI International University belong to BELTEI Group.\n"
                            "2. Well-organized management structure.\n"
                            "3. There are 2 study programs: National and International Programs.\n"
                            "4. There are 3 popular teaching-learning approaches: On-Campus Learning, Online Learning (E-Learning), and Blended Learning.\n"
                            "5. There are 13 main faculties with 45 majors:\n"
                            "   • Business Administration\n"
                            "   • Finance and Banking\n"
                            "   • Economics\n"
                            "   • Law\n"
                            "   • Education, Arts and Humanities\n"
                            "   • Tourism and Hospitality\n"
                            "   • Information Technology and Science\n"
                            "   • Digital Technology and Telecommunication\n"
                            "   • Engineering\n"
                            "   • Architecture\n"
                            "   • International Relations\n"
                            "   • Civil Aviation\n"
                            "   • Chinese\n"
                            "6. National and international lecturers holding doctoral degrees with many years of teaching experience.\n"
                            "7. The university has created a Mobile App 'BELTEI International University' to facilitate students' self-studies and research anytime and anywhere.\n"
                            "8. Well-known guest speakers, industry leaders and experts are invited every semester to share their knowledge and experiences (Experience sharing program).\n"
                            "9. Provide opportunities to participate in workshops, training programs, student exchange programs, field trips, practical training programs or internships at various organizations and companies domestically and internationally.\n"
                            "10. Students' certificates and degrees of all batches of all faculties are stored on the website: www.beltei.edu.kh for students to retrieve anytime for use.\n"
                            "11. Working priority for BELTEI Group and get a discount on tuition fees once becoming BELTEI staff.\n"
                            "12. Classrooms are equipped with modern devices, such as LCD projectors, air conditioners and CCTV for monitoring the teaching and learning process.\n"
                            "13. Digital Library for students to conduct research through digital documents and books as well as laboratories, job training, language, and computer rooms.\n"
                            "14. 1 Lecture Hall with 150 seats, 1 Auditorium with 800 seats and 1 Conference Hall with a capacity of 1200 seats, spacious parking lot, clean cafeteria, and modern lifts.\n"
                            "15. Outstanding students are prioritized for recruitment, such as staff, lecturers and members of the Management Team of BELTEI Group.\n"
                            "16. We have a cafeteria and a dormitory with spacious rooms to accommodate students from provinces and abroad with appropriate costs.\n"
                            "17. Offering student loans to ensure the sustainability of their study and enable them to successfully graduate.",
                        isDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildBodyText(String text, bool isDark) {
    return TextWidget(
      text,
      fontSize: 14,
      color: isDark ? Colors.grey[300] : Colors.black87,
      textAlign: TextAlign.justify,
    );
  }
  Widget _buildSliverAppBar(bool isDark, Color gold) {
    return SliverAppBar(
      pinned: true,
      centerTitle: true,
      expandedHeight: 60.0,
      backgroundColor: AppColor.backgroundColor,
      leading: const BackButton(color: AppColor.white),
      title: TextWidget(
        'Study at BELTEI',
        color: AppColor.white,
        fontWeight: FontWeight.w500,
        fontSize: 22,
      ),
    );
  }
  Widget _buildSectionTitle(String title, Color gold) {
    return Row(
      children: [
        Container(width: 4, height: 20, color: gold),
        const SizedBox(width: 8),
        TextWidget(
          title.toUpperCase(),
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ],
    );
  }

  Widget _buildMainCertificate(Color cardColor, bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            children: [
              Image.asset(
                'assets/images/img/img1.png',
                fit: BoxFit.contain,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Accreditation Committee of Cambodia (ACC) Full Accreditation 2021-2025",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAwardGrid(Color cardColor, bool isDark) {
    final List<Map<String, String>> awards = [
      {'img': 'assets/images/img/img_1.png'},
      {'img': 'assets/images/img/img_2.png'},
      {'img': 'assets/images/img/img_3.png'},
      {'img': 'assets/images/img/img_4.png'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemCount: awards.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: Image.asset(
            awards[index]['img']!,
            fit: BoxFit.contain,
          ),
        );
      },
    );
  }
}
