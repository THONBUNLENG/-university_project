import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../constants/app_color.dart';
import '../../../../widget_cus/text_widget.dart';

class BeltelGroupScreen extends StatelessWidget {
  const BeltelGroupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color textColor = isDark ? Colors.white : const Color(0xFF2C3E50);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          'BELTEI GROUP',
          color: AppColor.lightGold,
          fontWeight: FontWeight.w500,
          fontSize: 22,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildImage(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOtR9xrgIlklLsedPQOOB40CzFVMzQM-xzsQ&s",
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildImage(
                    "https://beltei.edu.kh/uploaded/university/news/images/411/53052309-c.jpg",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextWidget(
                  "BELTEI Group is a private company established on January 3, 1991 starting from the purchase and sale of real estate and apartment buildings.\n\n"
                  "With continuous development, in 1992 BELTEI also built a school building with 30 classrooms and leased the Lip Khun Chinese Language School, located at Building 25A, Street 105, Sangkat Boeung Prolit, Khan 7 Makara, Phnom Penh (currently BELTEI International School 6 - Orussey Branch).\n\n"
                  "On January 01, 2002, BELTEI Group established Chheng Hear General Education School located at Street 125, Phnom Penh, offering Chinese, General Education, English, and Computer programs.\n\n"
                  "In 2003, it was renamed to BELTEI International School to meet the growing demand for English and global education.\n\n"
                  "The name BELTEI represents 6 disciplines:\n"
                  "• Business\n"
                  "• Economics\n"
                  "• Law\n"
                  "• Tourism\n"
                  "• English\n"
                  "• Information Technology\n\n"
                  "Motto: Quality, Efficiency, Excellence, Morality.\n\n"
                  "BELTEI registered its trademark in 2007 with the Ministry of Commerce.\n\n"
                  "Awards & Recognition:\n"
                  "• TAYO ASEAN Award (2012)\n"
                  "• ASEAN+3 Young Entrepreneurs Award (2015)\n"
                  "• ISO 9001:2008 Certification (National & International)\n\n"
                  "Leadership:\n"
                  "H.E. Dr. Ly Chheng is the founder, Director General of BELTEI Group and Chairman of BELTEI International University.\n\n"
                  "Headquarters:\n"
                  "A 32-storey building located in Phnom Penh, serving as research, training, and administrative center.\n\n"
                  "Major Services:\n\n"
                  "1. BELTEI Construction\n"
                  "• Established: 1991\n"
                  "• Focus: Real estate & construction\n"
                  "• Slogan: Your Great Home, Your Great Life\n\n"
                  "2. BELTEI Education\n"
                  "• BELTEI International School (32 campuses)\n"
                  "• Programs: Khmer, English, Chinese, IT\n"
                  "• Degrees: Associate to Doctorate\n\n"
                  "BELTEI International University:\n"
                  "• Established: 2005\n"
                  "• 13 Colleges, 45 Majors\n"
                  "• Programs: National & International\n\n"
                  "3. BELTEI International Relations\n"
                  "• Study abroad programs\n"
                  "• Scholarships\n"
                  "• Exchange programs\n"
                  "• Visa support\n"
                  "• Slogan: The Path to Your Success\n\n"
                  "4. BELTEI International Test Center\n"
                  "Authorized for:\n"
                  "• TOEFL\n"
                  "• IELTS\n"
                  "• GRE\n"
                  "• SELT\n"
                  "• TOFAS\n\n"
                  "5. BELTEI Tours & Travel\n"
                  "• Established: 2012\n"
                  "• Slogan: The Best Choice for Your Family\n\n"
                  "6. BELTEI Charity Foundation\n"
                  "• Established: 2015\n"
                  "• Focus: Social support & education\n"
                  "• Motto: Education with morality and virtue",

                  fontSize: 14,
                  color: textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CachedNetworkImage(
        imageUrl: url,
        height: 220,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: 220,
          alignment: Alignment.center,
          child: const CircularProgressIndicator(),
        ),
        errorWidget: (context, url, error) => Container(
          height: 220,
          color: Colors.grey[300],
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image, size: 40),
        ),
      ),
    );
  }
}
