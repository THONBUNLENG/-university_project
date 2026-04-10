import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../constants/app_color.dart';
import '../../../../widget_cus/text_widget.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch $urlString");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? theme.scaffoldBackgroundColor
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "Support & Contact",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSupportHeader(),
          const SizedBox(height: 20),

          _buildSocialCard(
            title: "BELTEI International School",
            subtitle: "Visit our official website",
            icon: Icons.language,
            color: const Color(0xFF0054A6),
            onTap: () => _launchURL("https://www.beltei.edu.kh"),
            isDark: isDark,
          ),

          _buildSocialCard(
            title: "Telegram",
            subtitle: "Join our channel for instant updates",
            icon: Icons.send,
            color: const Color(0xFF0088CC),
            onTap: () => _launchURL("https://t.me/s/belteiBICC?before=25857"),
            isDark: isDark,
          ),

          _buildSocialCard(
            title: "Facebook Page",
            subtitle: "Follow us on Facebook",
            icon: Icons.facebook,
            color: const Color(0xFF1877F2),
            onTap: () =>
                _launchURL("https://www.facebook.com/belteiuniversity"),
            isDark: isDark,
          ),

          _buildSocialCard(
            title: "TikTok",
            subtitle: "Watch our latest campus life clips",
            icon: Icons.music_note,
            color: isDark ? Colors.white : Colors.black,
            onTap: () => _launchURL(
              "https://www.tiktok.com/@beltei_iu?is_from_webapp=1&sender_device=pc",
            ),
            isDark: isDark,
          ),

          _buildSocialCard(
            title: "YouTube",
            subtitle: "Watch tutorials and ceremonies",
            icon: Icons.play_circle_fill,
            color: const Color(0xFFFF0000),
            onTap: () => _launchURL("https://www.youtube.com/@belteigroup"),
            isDark: isDark,
          ),

          const SizedBox(height: 30),
          Center(
            child: TextWidget(
              "Available 8:00 AM - 5:00 PM",
              color: isDark ? Colors.grey[400] : Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportHeader() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: SizedBox(
        width: double.infinity,
        height: 180,
        child: Stack(
          children: [
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: "https://img1.wsimg.com/isteam/stock/87311",
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: Colors.grey[300]),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.headset_mic,
                      size: 50,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 10),
                    TextWidget(
                      "How can we help you?",
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    TextWidget(
                      "Select a platform to reach our team",
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14,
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

  Widget _buildSocialCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.1),
          child: Icon(icon, color: color),
        ),
        title: TextWidget(
          title,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black,
        ),
        subtitle: TextWidget(
          subtitle,
          color: isDark ? Colors.grey[400] : Colors.grey,
          fontSize: 12,
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: isDark ? Colors.grey[600] : Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
