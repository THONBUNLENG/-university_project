import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class ProfileLecturerScreen extends StatelessWidget {
  const ProfileLecturerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color tealTheme = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);
    final Color surfaceColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color mainTextColor = isDark ? Colors.white : Colors.black;
    final Color labelTextColor = isDark ? Colors.white60 : Colors.grey.shade700;
    final Color dividerColor = isDark
        ? Colors.white12
        : const Color(0xFFEEEEEE);

    return Scaffold(
      // Keep the top area teal or match the background
      backgroundColor: tealTheme,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 30),
            decoration: BoxDecoration(color: tealTheme),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white10 : Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: CachedNetworkImage(
                    imageUrl:
                        "https://t4.ftcdn.net/jpg/03/00/51/87/360_F_300518712_X85rS4r7D9oH6sV8A0u1p1n7lA5R9oGj.jpg",
                    imageBuilder: (context, imageProvider) => CircleAvatar(
                      radius: 50,
                      backgroundImage: imageProvider,
                    ),
                    placeholder: (context, url) => const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextWidget(
                  'Heng Chhunlay',
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 5),
                TextWidget(
                  "ID Card : SE02467",
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 14,
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 30,
                  ),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidget(
                          "My Profile",
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: mainTextColor,
                        ),
                        Icon(
                          Icons.person_outline,
                          color: isDark ? Colors.tealAccent : tealTheme,
                          size: 28,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Divider(thickness: 1, color: dividerColor),
                    _buildProfileRow(
                      context,
                      "Name in Khmer :",
                      "ហេង ឈុនឡាយ",
                      mainTextColor,
                      labelTextColor,
                      dividerColor,
                    ),
                    _buildProfileRow(
                      context,
                      "Name in Latin :",
                      "Heng Chhunlay",
                      mainTextColor,
                      labelTextColor,
                      dividerColor,
                    ),
                    _buildProfileRow(
                      context,
                      "Gender :",
                      "Female",
                      mainTextColor,
                      labelTextColor,
                      dividerColor,
                    ),
                    _buildProfileRow(
                      context,
                      "Date of Birth :",
                      "29-03-2003",
                      mainTextColor,
                      labelTextColor,
                      dividerColor,
                    ),
                    _buildProfileRow(
                      context,
                      "Phone Number :",
                      "012999888",
                      mainTextColor,
                      labelTextColor,
                      dividerColor,
                    ),
                    _buildProfileRow(
                      context,
                      "Email :",
                      "test@gmail.com",
                      mainTextColor,
                      labelTextColor,
                      dividerColor,
                    ),
                    _buildAddressRow(
                      context,
                      "Address :",
                      "House No 1, Street No 156, Ou Thum, Banteay Neang, Mongkol Borei, Banteay Meanchey",
                      mainTextColor,
                      labelTextColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileRow(
    BuildContext context,
    String label,
    String value,
    Color textCol,
    Color labelCol,
    Color divCol,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(label, color: labelCol, fontSize: 14),
              const SizedBox(width: 10),
              Flexible(
                child: TextWidget(
                  value,
                  color: textCol,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, color: divCol),
      ],
    );
  }

  Widget _buildAddressRow(
    BuildContext context,
    String label,
    String value,
    Color textCol,
    Color labelCol,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(label, color: labelCol, fontSize: 14),
              const SizedBox(width: 8),
              Expanded(
                child: TextWidget(
                  value,
                  color: textCol,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.left,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
