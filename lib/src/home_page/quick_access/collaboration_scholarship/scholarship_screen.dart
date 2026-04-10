import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../constants/app_color.dart';

class ScholarshipScreen extends StatelessWidget {
  const ScholarshipScreen({super.key});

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
          "Scholarship",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: scholarshipCountries.length,
              itemBuilder: (context, index) {
                return _buildCountryCard(
                  context,
                  scholarshipCountries[index],
                  cardColor,
                  textColor,
                  isDark,
                );
              },
            ),
          ),
          _buildContactFooter(isDark),
        ],
      ),
    );
  }

  Widget _buildCountryCard(
    BuildContext context,
    Map<String, dynamic> country,
    Color cardBg,
    Color textCol,
    bool isDark,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: EdgeInsets.zero,
          leading: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300, width: 0.5),
            ),
            child: Image.asset(
              country['flag'],
              width: 55,
              height: 35,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.flag, size: 35),
            ),
          ),
          title: TextWidget(
            country['name'],
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: textCol,
          ),
          children: [
            if (country['universities'].isNotEmpty)
              _buildUniversityList(country['universities'], isDark)
            else
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: TextWidget(
                  "Information coming soon...",
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildUniversityList(List universities, bool isDark) {
    final textColor = isDark ? Colors.white : const Color(0xFF2C3E50);
    final borderColor = Colors.grey.withValues(alpha: 0.4);

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      decoration: BoxDecoration(border: Border.all(color: borderColor)),
      child: Column(
        children: universities.map<Widget>((uni) {
          final int index = universities.indexOf(uni);
          final bool isLast = index == universities.length - 1;

          return Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: isLast
                    ? BorderSide.none
                    : BorderSide(color: borderColor),
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Container(
                    width: 35,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(right: BorderSide(color: borderColor)),
                    ),
                    child: Text(
                      uni['rank'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border(right: BorderSide(color: borderColor)),
                      ),
                      child: Text(
                        uni['name'],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border(right: BorderSide(color: borderColor)),
                      ),
                      child: Text(
                        uni['details'],
                        style: TextStyle(
                          color: textColor,
                          fontSize: 10,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: 85,
                    padding: const EdgeInsets.all(6),
                    alignment: Alignment.center,
                    child: CachedNetworkImage(
                      imageUrl: uni['logo'],
                      fit: BoxFit.cover,
                      placeholder: (_, _) => const Center(
                        child: CircularProgressIndicator(strokeWidth: 1),
                      ),
                      errorWidget: (_, _, _) =>
                          const Icon(Icons.image, size: 24, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildContactFooter(bool isDark) {
    final Color secondaryTextColor = isDark
        ? Colors.white70
        : const Color(0xFF455A64);
    final Color dividerColor = isDark ? Colors.white24 : Colors.grey.shade400;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      color: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFE9EBED),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 6,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/images/beltei_international.png',
                        width: 35,
                        height: 35,
                        errorBuilder: (_, _, _) =>
                            const Icon(Icons.school, size: 30),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              "More Information: Beltei International Relations",
                              fontWeight: FontWeight.bold,
                              fontSize: 10.5,
                            ),
                            const SizedBox(height: 4),
                            _footerIconText(
                              Icons.phone_android_outlined,
                              "077 77 66 08, 078 55 57 55",
                              secondaryTextColor,
                            ),
                            _footerIconText(
                              null,
                              "078 99 99 08, 010 86 98 98",
                              secondaryTextColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 55,
                  width: 1,
                  color: dividerColor,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                ),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _footerIconText(
                        Icons.facebook,
                        "beltei relations",
                        secondaryTextColor,
                      ),
                      const SizedBox(height: 4),
                      _footerIconText(
                        Icons.email_outlined,
                        "bir@beltei.edu.kh",
                        secondaryTextColor,
                      ),
                      const SizedBox(height: 4),
                      _footerIconText(
                        Icons.language,
                        "beltei.edu.kh/bir",
                        secondaryTextColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 8),
            TextWidget(
              "#171 Nehru Blvd (215) Sangkat Phsar Daeum Kor, Khan Toul Kouk Phnom Penh",
              textAlign: TextAlign.center,
              fontSize: 8,
              color: secondaryTextColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _footerIconText(IconData? icon, String text, Color color) {
    return Row(
      children: [
        if (icon != null)
          Icon(icon, size: 12, color: color.withValues(alpha: 0.7)),
        if (icon == null) const SizedBox(width: 12),
        const SizedBox(width: 4),
        Expanded(
          child: TextWidget(
            text,
            fontSize: 10,
            color: color,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

final List<Map<String, dynamic>> scholarshipCountries = [
  {
    "name": "Australia",
    "flag": "assets/flag/australia.png",
    "universities": [
      {
        "rank": "1",
        "name": "Concord English College",
        "details":
            "Offers \"Scholarship Value\", which is basically how much tuition support (discount) you can get. It reduces tuition from \$380/week to about \$200/week. [45%-50%]",
        "logo":
            "https://images.ctfassets.net/8spzerprfs0w/drupal_631a_concord-college-schulgebaeude/f6f208a6adcc091e9623be8137486523/concord-college-schulgebaeude.jpg?w=667&h=334&fl=progressive&q=40&fm=jpg&fit=fill",
      },
      {
        "rank": "2",
        "name": "Deakin College",
        "details":
            "Offers to all Cambodian citizens living outside Cambodia who apply to Deakin College automatically receive a 20% tuition discount that already included in the offer letter with no separate application needed.",
        "logo":
            "https://images.unsplash.com/photo-1562774053-701939374585?q=80&w=300&fit=crop",
      },
      {
        "rank": "3",
        "name": "Deakin College",
        "details":
            "1. Deakin College Foundation Pathway Scholarship\n2. Vice-Chancellor's Academic Excellence Scholarship\n3. Deakin International Scholarship\n4. Deakin STEM Scholarship",
        "logo":
            "https://images.unsplash.com/photo-1562774053-701939374585?q=80&w=300&fit=crop",
      },
    ],
  },
  {
    "name": "China",
    "flag": "assets/flag/china.png",
    "universities": [
      {
        "rank": "4",
        "name": "Tsinghua University",
        "details":
            "CSC Scholarship, Full Scholarship, Partial Scholarship for International Students.",
        "logo":
            "https://images.unsplash.com/photo-1592280771190-3e2e4d571952?q=80&w=300&fit=crop",
      },
    ],
  },
  {
    "name": "Canada",
    "flag": "assets/flag/canada.png",
    "universities": [
      {
        "rank": "5",
        "name": "Fairleigh Dickinson University",
        "details":
        "Merit-Based Scholarships 30%–65% tuition reduction depending on grades & application strength.",
        "logo":
        "https://student-public.s3.ap-southeast-1.amazonaws.com/prod/blogs/qrfLAliZfSpdlEgtgmuTMddl3toxbkOMGzSNMDnm.jpg",
      },
      {
        "rank": "6",
        "name": "Fairleigh Dickinson University",
        "details":
        "Offers Global Scholars Program to 12 - 15 students per year",
        "logo":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRSBN--uDSmZGGttwn-hnMxFR0KD7lR9_0zLw&s",
      },

  ]},
  {
    "name": "Indonesia",
    "flag": "assets/flag/indonesia.png",
    "universities": [

      {
        "rank": "7",
        "name": "Binus University",
        "details":
        "50%,30%,15%",
        "logo":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYQx5RA7g9DEldtYA4BZs8Jjp7SupX0iAmCw&s",
      },

    ],
  },

  {
    "name": "Japan",
    "flag": "assets/flag/japan.png",
    "universities": [

      {
        "rank": "8",
        "name": "University of Hyogo",
        "details":
        "Offers MEXT Scholarship (Japanese Government) to 8 Students",
        "logo":
        "https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Univ-of-Hyogo-KobeGakuentoshi-Campus-AdminOffice.jpg/250px-Univ-of-Hyogo-KobeGakuentoshi-Campus-AdminOffice.jpg",
      },
      {
        "rank": "9",
        "name": "University of Hyogo",
        "details":
        "100% and 50% off tuition",
        "logo":
        "https://upload.wikimedia.org/wikipedia/commons/thumb/c/cd/Univ-of-Hyogo-KobeGakuentoshi-Campus-AdminOffice.jpg/250px-Univ-of-Hyogo-KobeGakuentoshi-Campus-AdminOffice.jpg",
      },
      {
        "rank": "10",
        "name": "Soka University",
        "details":
        "Master’s Degree 40–50% of tuition",
        "logo":
        "https://www.soka.edu/sites/default/files/styles/news__detail/public/images/2019-11/peace%20lake%20founders%20hall.jpg?h=56b31d4e&itok=FRtLDj9I",
      },
      {
        "rank": "11",
        "name": "Soka University",
        "details":
        "Doctoral (PhD) 30–40% of tuition",
        "logo":
        "https://www.soka.edu/sites/default/files/styles/news__detail/public/images/2019-11/peace%20lake%20founders%20hall.jpg?h=56b31d4e&itok=FRtLDj9I",
      },


  ]},
  {
    "name": "Singapore",
    "flag": "assets/flag/singapore.png",
    "universities": [

      {
        "rank": "12",
        "name": "Singapore Institute of Management",
        "details":
        "Diploma Programs Academic Excellence Scholarship for 100% tuition fee waiver (course fee only)",
        "logo":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGhSf-PSyFhDkKs8assNUjtmdgm7E7GAPEiA&s",
      },
      {
        "rank": "13",
        "name": "Singapore Institute of Management",
        "details":
        "Diploma Programs Merit Scholarship for 50% tuition fee waiver (course fee only",
        "logo":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGhSf-PSyFhDkKs8assNUjtmdgm7E7GAPEiA&s",
      },
      {
        "rank": "14",
        "name": "Singapore Institute of Management",
        "details":
        "Undergraduate Programs SIM Award S\$15,000 (deducted from university-partner tuition fees)",
        "logo":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGhSf-PSyFhDkKs8assNUjtmdgm7E7GAPEiA&s",
      },
      {
        "rank": "15",
        "name": "Singapore Institute of Management",
        "details":
        "Undergraduate Programs Sports & Artistic Talent Award S\$15,000 (tuition reduction)",
        "logo":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGhSf-PSyFhDkKs8assNUjtmdgm7E7GAPEiA&s",
      },
    ],
  },
  {
    "name": "South Korea",
    "flag": "assets/flag/south_korea.png",
    "universities": [
      {
        "rank": "16",
        "name": "University of California, Berkeley",
        "details":
        "Scholarship for Undergraduate Students",
        "logo":"https://encrypted-tbn0.gstatic.com/images?q="

      }


    ],
  },
  {
    "name": "United States",
    "flag": "assets/flag/usa.png",
    "universities": [
      {
        "rank": "17",
        "name": "University of California, Berkeley",
        "details":
        "Scholarship for Undergraduate Students",
        "logo":"https://encrypted-tbn0.gstatic.com/images?q="
      },
      {
        "rank": "18",
        "name": "University of California, Berkeley",
        "details":
        "Scholarship for Undergraduate Students",
        "logo":"https://encrypted-tbn0.gstatic.com/images?q="

      }
    ],
  },
];
