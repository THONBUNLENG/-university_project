import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/quick_access/university_overview/purpose_screen.dart';
import 'package:school_app/src/home_page/quick_access/university_overview/study_at_beltei_screen.dart';
import 'package:school_app/src/home_page/quick_access/university_overview/vision_mission_goal_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../constants/app_color.dart';
import 'beltei_group_screen.dart';
import 'chairman_message_screen.dart';

class UniversityOverviewScreen extends StatefulWidget {
  const UniversityOverviewScreen({super.key});

  @override
  State<UniversityOverviewScreen> createState() =>
      _UniversityOverviewScreenState();
}

class _UniversityOverviewScreenState extends State<UniversityOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme
        .of(context)
        .brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColor = isDark ? Colors.white70 : const Color(0xFF333333);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: AppColor.backgroundColor,
        leading: const BackButton(color: AppColor.white),
        title: TextWidget(
          'University Overview',
          color: AppColor.white,
          fontWeight: FontWeight.w500,
          fontSize: 22,
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        children: [
          _buildMenuCard(
            context,
            title: 'Message From Chairman',
            cardColor: cardColor,
            textColor: textColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChairmanMessageScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 11),
          _buildMenuCard(
            context,
            title: 'Purpose',
            cardColor: cardColor,
            textColor: textColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PurposeScreen(isDark: isDark),
                ),
              );
            },
          ),
          const SizedBox(height: 11),
          _buildMenuCard(
            context,
            title: 'Vision, Mission and Goal',
            cardColor: cardColor,
            textColor: textColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => VisionMissionPage()),
              );
            },
          ),
          const SizedBox(height: 11),
          _buildMenuCard(
            context,
            title: 'BELTEI Group',
            cardColor: cardColor,
            textColor: textColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BeltelGroupScreen()),
              );
            },
          ),
          const SizedBox(height: 11),
          _buildMenuCard(
            context,
            title: 'Why Study At BELTEI-IU',
            cardColor: cardColor,
            textColor: textColor,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => AccreditationScreen()));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, {
    required String title,
    required Color cardColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: Theme
                  .of(context)
                  .brightness == Brightness.dark
                  ? 0.2
                  : 0.05,
            ),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          child: Row(
            children: [
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                    height: 1.3,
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
