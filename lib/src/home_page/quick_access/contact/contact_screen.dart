import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';

class ContactItem {
  final String title;
  final String address;
  final String tel;
  final String mobile;
  final String email;
  final String imagePath;
  final String facebookUrl;

  ContactItem({
    required this.title,
    required this.address,
    required this.tel,
    required this.mobile,
    required this.email,
    required this.imagePath,
    this.facebookUrl = "https://www.facebook.com/belteiuniversity",
  });
}

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<ContactItem> _allContacts = [
    ContactItem(
      title: "BELTEI Group Headquarters",
      address:
          "#171, Nehru Blvd (St. 215), Sangkat Phsar Deoum Kor, Khan Toul Kork, Phnom Penh",
      tel: "023 999 986",
      mobile: "089 779 999",
      email: "ho-admin@beltei.edu.kh",
      imagePath: "assets/images/beltei_group.png",
    ),
    ContactItem(
      title: " BELTEI University (Tuol Sleng)",
      address: "#77, Street 125, Sangkat Vealvong, Khan 7 Makara, Phnom Penh",
      tel: "023 986 555",
      mobile: "017 990 707",
      email: "bis1@beltei.edu.kh",
      imagePath: "assets/images/beltel.png",
    ),
  ];

  List<ContactItem> _filteredContacts = [];

  @override
  void initState() {
    super.initState();
    _filteredContacts = _allContacts;
  }

  void _filterSearch(String query) {
    setState(() {
      _filteredContacts = _allContacts
          .where(
            (item) => item.title.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "Contacts".tr,
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildSearchBar(isDark),
          Expanded(
            child: _filteredContacts.isEmpty
                ? _buildNotFoundState(isDark)
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredContacts.length,
                    itemBuilder: (context, index) =>
                        _buildContactCard(_filteredContacts[index], isDark),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      child: TextField(
        controller: _searchController,
        onChanged: _filterSearch,
        style: TextStyle(color: isDark ? Colors.white : Colors.black87),
        decoration: InputDecoration(
          hintText: "Search...".tr,
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    _searchController.clear();
                    _filterSearch("");
                  },
                )
              : null,
          filled: true,
          fillColor: isDark ? Colors.black26 : Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildNotFoundState(bool isDark) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/not-found.json',
              width: 220,
              height: 220,
            ),
            const SizedBox(height: 16),
            TextWidget(
              "No results found".tr,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white54 : Colors.grey,
            ),
            const SizedBox(height: 8),
            TextWidget(
              "Try searching for another campus".tr,
              fontSize: 14,
              color: isDark ? Colors.white38 : Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(ContactItem contact, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  contact.imagePath,
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: TextWidget(
                  contact.title,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          _infoRow(contact.address, isDark),
          _infoRow("Tel : ${contact.tel}", isDark),
          _infoRow("Mobile : ${contact.mobile}", isDark),
          _infoRow("Email : ${contact.email}", isDark),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _actionIcon(
                Icons.facebook,
                () => _launch(contact.facebookUrl),
                isDark,
              ),
              _actionIcon(
                Icons.email,
                () => _launch("mailto:${contact.email}"),
                isDark,
              ),
              _actionIcon(
                Icons.phone,
                () => _launch("tel:${contact.tel}"),
                isDark,
              ),
              _actionIcon(Icons.location_on, () {
                // Navigate to LocationScreen
              }, isDark),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: TextWidget(
        text,
        fontSize: 13,
        color: isDark ? Colors.white70 : Colors.black87,
      ),
    );
  }

  Widget _actionIcon(IconData icon, VoidCallback onTap, bool isDark) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: isDark ? AppColor.lightGold : Colors.black87,
        size: 26,
      ),
    );
  }

  Future<void> _launch(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
