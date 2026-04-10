import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';

class BeltelGroupLocationScreen extends StatefulWidget {
  const BeltelGroupLocationScreen({super.key});

  @override
  State<BeltelGroupLocationScreen> createState() => _BeltelGroupLocationScreenState();
}

class _BeltelGroupLocationScreenState extends State<BeltelGroupLocationScreen> {
  static const LatLng _hqLocation = LatLng(11.5495, 104.9150);

  Future<void> _launchDirections() async {
    final String googleMapsUrl =
        "https://www.google.com/maps/search/?api=1&query=${_hqLocation.latitude},${_hqLocation.longitude}";
    final String appleMapsUrl =
        "https://maps.apple.com/?q=${_hqLocation.latitude},${_hqLocation.longitude}";

    final Uri googleUri = Uri.parse(googleMapsUrl);
    final Uri appleUri = Uri.parse(appleMapsUrl);

    try {
      if (await canLaunchUrl(googleUri)) {
        await launchUrl(googleUri, mode: LaunchMode.externalApplication);
      } else if (await canLaunchUrl(appleUri)) {
        await launchUrl(appleUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint("Error launching maps: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color contentTextColor = isDark ? Colors.white70 : Colors.black87;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "BELTEI Group Headquarters",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMapHeader(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildQuickActions(),
                  const SizedBox(height: 24),
                  _buildSectionTitle("Headquarters Information".tr),
                  const SizedBox(height: 12),
                  TextWidget(
                    'BELTEI Group Headquarters is located at Building № 57, Mao Tse Toung Blvd, Sangkat Boeung Keng Kang I, Khan Boeung Keng Kang, Phnom Penh. This central hub manages the overall operations of BELTEI International School, University, and Construction projects across Cambodia.',
                    fontSize: 15,
                    color: contentTextColor,
                  ),
                  const SizedBox(height: 24),
                  _buildContactCard(cardColor),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapHeader() {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: _hqLocation,
          zoom: 16, // Slightly zoomed in for city center
        ),
        markers: {
          Marker(
            markerId: const MarkerId('beltei_hq'),
            position: _hqLocation,
            infoWindow: const InfoWindow(title: 'BELTEI Group Headquarters'),
          ),
        },
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _launchDirections,
            icon: const Icon(Icons.directions_rounded, color: Colors.white),
            label: TextWidget("Directions", color: Colors.white),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0054A6),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        _circleIconButton(
          Icons.phone,
          () => launchUrl(Uri.parse("tel:023999986")),
        ),
        const SizedBox(width: 12),
        _circleIconButton(
          Icons.language,
          () => launchUrl(Uri.parse("https://www.beltei.edu.kh")),
        ),
      ],
    );
  }

  Widget _circleIconButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.lightGold),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColor.lightGold, size: 22),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: AppColor.lightGold,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        TextWidget(title, fontSize: 18, fontWeight: FontWeight.bold),
      ],
    );
  }

  Widget _buildContactCard(Color cardColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          _contactItem(Icons.phone_in_talk_rounded, "023 9999 86"),
          const Divider(height: 24),
          _contactItem(Icons.email_outlined, "info@beltei.edu.kh"),
        ],
      ),
    );
  }

  Widget _contactItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColor.lightGold, size: 20),
        const SizedBox(width: 15),
        TextWidget(text, fontSize: 15, fontWeight: FontWeight.w500),
      ],
    );
  }
}
