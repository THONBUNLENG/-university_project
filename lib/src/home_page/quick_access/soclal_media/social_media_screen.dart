import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';

class SocilaMediaScreen extends StatefulWidget {
  const SocilaMediaScreen({super.key});

  @override
  State<SocilaMediaScreen> createState() => _SocilaMediaScreenState();
}

class _SocilaMediaScreenState extends State<SocilaMediaScreen> {

  Future<void> _launchSocialUrl(String urlPath) async {
    final Uri url = Uri.parse(urlPath);
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      debugPrint("Error launching URL: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "facebook_page".tr,
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: fbPages.length,
        itemBuilder: (context, index) {
          return _buildFacebookCard(fbPages[index], isDark);
        },
      ),
    );
  }

  Widget _buildFacebookCard(FacebookPageModel page, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            width: 60,
            height: 60,
            color: Colors.grey.shade100,
            child: Image.asset(
              page.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.facebook, color: Color(0xFF1877F2), size: 40),
            ),
          ),
        ),
        title: Text(
          page.title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            page.username,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white54 : Colors.grey.shade600,
            ),
          ),
        ),
        onTap: () => _launchSocialUrl(page.url),
      ),
    );
  }
}

class FacebookPageModel {
  final String title;
  final String username;
  final String imagePath;
  final String url;

  FacebookPageModel({
    required this.title,
    required this.username,
    required this.imagePath,
    required this.url,
  });
}

final List<FacebookPageModel> fbPages = [
  FacebookPageModel(
    title: "LY Chheng, Director-General of BELTEI Group",
    username: "@lychhengbeltei",
    imagePath: "assets/images/dg_ly_chheng.png",
    url: "https://fb.com/lychhengbeltei",
  ),
  FacebookPageModel(
    title: "BELTEI Construction",
    username: "@belteiconstruction",
    imagePath: "assets/images/beltel_construction.png",
    url: "https://fb.com/belteiconstruction",
  ),
  FacebookPageModel(
    title: "BELTEI International School",
    username: "@belteischool",
    imagePath: "assets/images/beltel_school.png",
    url: "https://fb.com/belteischool",
  ),
  FacebookPageModel(
    title: "BELTEI International University",
    username: "@belteiuniversity",
    imagePath: "assets/images/beltel_university.png",
    url: "https://fb.com/belteiuniversity",
  ),
];
