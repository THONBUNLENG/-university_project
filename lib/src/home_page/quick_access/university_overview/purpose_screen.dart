import 'package:flutter/material.dart';

import '../../../../constants/app_color.dart';
import '../../../../widget_cus/text_widget.dart';

class PurposeScreen extends StatelessWidget {
  final bool isDark;

  const PurposeScreen({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          'Purpose',
          color: AppColor.lightGold,
          fontWeight: FontWeight.w500,
          fontSize: 22,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildSection(
              context,
              title: "Contribution to the Nation",
              description:
                  "Contributes to improve the educational sector and increase human resources effectively in Cambodia with Royal government which the Ministry of Education Youth and Sport and the Accreditation Committee of Cambodia (ACC) are secretariats...",
              icon: Icons.account_balance_rounded,
              showPartners: true,
            ),
            _buildSection(
              context,
              title: "Empowering National Students",
              description:
                  "Attract the students of BELTEI International School as well as the students from the provinces all over the country who have graduated from high school (BacII), to pursue their higher education at BELTEI International University.",
              icon: Icons.school_rounded,
              showPartners: false,
            ),
            _buildSection(
              context,
              title: "Global Academic Hub",
              description:
                  "Recruits the foreigners who work in Cambodia and foreign students from other countries in the world to pursue their higher education at BELTEI International University in Cambodia.",
              icon: Icons.public_rounded,
              showPartners: false,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    bool showPartners = false,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColor.lightGold.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColor.lightGold, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: TextWidget(
                  title,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextWidget(
            description,
            fontSize: 14,
            color: isDark ? Colors.white70 : Colors.black87,
            textAlign: TextAlign.justify,
          ),
          if (showPartners) ...[
            const SizedBox(height: 20),
            const Divider(color: Colors.grey, thickness: 0.2),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [_buildPartnerLogo("MoEYS"), _buildPartnerLogo("ACC")],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPartnerLogo(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColor.black.withValues(alpha: 0.1),
      ),
      child: TextWidget(
        name,
        fontSize: 12,
        fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black
      ),
    );
  }
}
