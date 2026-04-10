import 'package:flutter/material.dart';

import '../../../../constants/app_color.dart';
import '../../../../widget_cus/text_widget.dart';

class VisionMissionPage extends StatelessWidget {
  const VisionMissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColor = isDark ? Colors.white : const Color(0xFF2C3E50);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "Vision Mission And Goal",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "VISION MISSION AND GOALS",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildSectionCard(
              title: "Vision",
              content:
                  "BELTEI International University will become the most well-known university in Cambodia with high quality education aligned with national and international standards, recognized worldwide.\n\n"
                  "BELTEI INTERNATIONAL UNIVERSITY\n"
                  "The Future of Global Leaders",
              cardColor: cardColor,
              textColor: textColor,
              icon: Icons.visibility,
            ),

            const SizedBox(height: 16),

            _buildSectionCard(
              title: "Mission",
              content:
                  "• Provide students with knowledge, critical thinking, analytical, communication, numeracy, IT, and English skills.\n\n"
                  "• Build patriotism, cultural preservation, morality, and respect for laws.\n\n"
                  "• Offer programs from bridging courses to doctoral degrees aligned with international standards.\n\n"
                  "• Develop leadership: dare to think, speak, act, and take responsibility.\n\n"
                  "• Invite professionals to enhance learning through real-world experience.",
              cardColor: cardColor,
              textColor: textColor,
              icon: Icons.flag,
            ),

            const SizedBox(height: 16),

            _buildSectionCard(
              title: "Goals",
              content:
                  "• Graduates will receive high-quality education aligned with national and international standards and have opportunities to transfer abroad.\n\n"
                  "• Students will gain strong academic knowledge, professional skills, language ability, and become responsible citizens following BELTEI values:\n"
                  "Quality, Efficiency, Excellence, Morality, Virtue.",
              cardColor: cardColor,
              textColor: textColor,
              icon: Icons.track_changes,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required String content,
    required Color cardColor,
    required Color textColor,
    required IconData icon,
  }) {
    return Card(
      color: cardColor,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blueAccent),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Text(
              content,
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: textColor.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
