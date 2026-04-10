import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';

class AdmissionScreen extends StatelessWidget {
  const AdmissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    final List<AdmissionData> admissionList = _getFullAdmissionData();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: Text(
          "ADMISSION".tr,
          style: const TextStyle(
            color: AppColor.lightGold,
            fontWeight: FontWeight.bold,
            fontSize: 16,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: admissionList.length,
        itemBuilder: (context, index) {
          return _buildAdmissionTile(
            admissionList[index],
            cardColor,
            isDark,
            context,
          );
        },
      ),
    );
  }

  Widget _buildAdmissionTile(
    AdmissionData data,
    Color cardBg,
    bool isDark,
    BuildContext context,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          iconColor: AppColor.accentGold,
          collapsedIconColor: AppColor.black,
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          title: TextWidget(
            "${data.id}. ${data.title}",
            fontWeight: FontWeight.w900,
            color: isDark ? Colors.white : AppColor.black,
            fontSize: 16,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(height: 1, thickness: 0.5),
                  const SizedBox(height: 15),

                  _buildSectionHeader(
                    data.id == "4" ? "APPLICANTS" : "GENERAL CONDITIONS",
                  ),
                  const SizedBox(height: 10),
                  _buildContentText(data.content1, isDark),

                  const SizedBox(height: 20),
                  _buildSectionHeader(
                    data.id == "4"
                        ? "ADMISSION REQUIREMENTS"
                        : "ENROLLMENT REQUISITES",
                  ),
                  const SizedBox(height: 10),
                  _buildContentText(data.content2, isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Container(width: 4, height: 16, color: AppColor.accentGold),
        const SizedBox(width: 10),
        TextWidget(
          title,
          fontWeight: FontWeight.bold,
          fontSize: 13,
          color: AppColor.accentGold,
          letterSpacing: 1.0,
        ),
      ],
    );
  }

  Widget _buildContentText(String text, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13.5,
        height: 1.6,
        color: isDark ? Colors.white70 : Colors.black87,
        letterSpacing: 0.2,
      ),
    );
  }

  List<AdmissionData> _getFullAdmissionData() {
    return [
      AdmissionData(
        id: "1",
        title: "Associate Degrees",
        content1:
            "1- Candidates of both sexes, Cambodian or foreign students, monks, civil servants, company employees, and general citizens have the right to apply...\n\n2- Applicants are able to choose the three Learning Approaches:\n• On-Campus Learning\n• Online Learning\n• Blended Learning\n\n3- The University reserves all rights to change the learning approaches if necessary.",
        content2:
            "1- National Program (NP): Students have completed Grade 12.\n\n2- International Program (IP):\n• Completed Grade 12.\n• Must take the English Proficiency Test.",
      ),
      AdmissionData(
        id: "2",
        title: "Bachelor's Degrees",
        content1:
            "1- Candidates of both sexes, Cambodian or foreign students, monks, civil servants, and general citizens are eligible...\n\n2- Learning Approaches include On-Campus, Online, and Blended options with mandatory internships for each subject.",
        content2:
            "1- National Program (NP): High school diploma required.\n\n2- International Program (IP):\n• High school diploma required.\n• English Proficiency Test required.\n• IELTS 5.0+ or TOEFL iBT 45+ eligible for automatic enrollment.\n• BELTEI Level 10 graduates eligible automatically.",
      ),
      AdmissionData(
        id: "3",
        title: "Master's Degrees",
        content1:
            "1- Open to all qualified candidates (local/foreign) fulfilling entrance exam obligations set by the MoEYS.\n\n2- Flexible learning approaches (On-Campus, Online, Blended) available depending on university requirements.",
        content2:
            "1- Must hold a Bachelor’s degree.\n2- English Proficiency Test required.\n3- IELTS 6.0+ or TOEFL iBT 65+ eligible automatically.\n4- BELTEI Bachelor graduates with CGPA 3.0+ eligible automatically.",
      ),
      AdmissionData(
        id: "4",
        title: "Doctoral Degrees",
        content1:
            "All Candidates (students, alumni, monks, public servants, and foreigners) are eligible to apply by submitting the university application form.",
        content2:
            "• Must hold a Master’s Degree.\n• Required to take an English Proficiency Test.\n• BELTEI Master's graduates (GPA 3.0 within a year) eligible automatically.\n• TOEFL iBT 65+ or IELTS 6.0+ eligible automatically.\n• Good knowledge in scientific research required.",
      ),
    ];
  }
}

class AdmissionData {
  final String id;
  final String title;
  final String content1;
  final String content2;

  AdmissionData({
    required this.id,
    required this.title,
    required this.content1,
    required this.content2,
  });
}
