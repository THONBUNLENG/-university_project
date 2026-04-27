import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../constants/app_color.dart';
import '../../../../widget_cus/text_widget.dart';

class Faculty {
  final int id;
  final String name;

  Faculty({required this.id, required this.name});
}

class ChairmanMessageScreen extends StatelessWidget {
  const ChairmanMessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? theme.scaffoldBackgroundColor
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: AppColor.backgroundColor,
        leading: const BackButton(color: AppColor.white),
        title: TextWidget(
          "Chairman's Message",
          color: AppColor.white,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(isDark),
            const SizedBox(height: 25),
            _buildSectionTitle("Welcome Message"),
            const SizedBox(height: 10),
            _buildBodyText(
              "With great reverence, I warmly welcome Samdech, Your Excellencies, Lok Oknha, Lok Chumteav, Civil Servants, Staff, Lecturers, Teachers, NGO staff, especially all Students, Ladies and Gentlemen who have decided to pursue their undergraduate studies at BELTEI International University to improve knowledge and ability to achieve their future goals.BELTEI International University was established with the purpose of contributing to the development of higher education in Cambodia and the growth of human capital with"
              "Quality, Efficiency, Excellence, Morality, and Virtue It aligns with the Royal Government's Rectangular Strategy formulated by Samdech Akka Moha Sena Padei Techo HUN SEN, the Former Prime Minister, who is the National Hero, the Top Founder, Special Guide, and Operator of the Win-Win Policy Who Brings Peace and Full National Unity! It also aligns with the Pentagonal Strategy of the Royal Government's 7th Mandate of the National Assembly led by Samdech Moha Borvor Thipadei HUN MANET, the Prime Minister of Cambodia,"
              " who is a competent leader to lead the country for peace and development of all sectors. Currently, the University has been offering at the Associate Degrees, Bachelor’s Degrees, Master’s Degrees Doctoral Degrees for National and International Programs with 12 main Faculties as follows:",
              isDark,
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("Faculties"),
            const SizedBox(height: 10),
            _buildFacultiesGrid(isDark),

            const SizedBox(height: 25),
            _buildSectionTitle("Learning Approaches"),
            const SizedBox(height: 10),
            _buildBulletPoint("On-Campus Learning", Icons.school, isDark),
            _buildBulletPoint("Online Learning", Icons.computer, isDark),
            _buildBulletPoint("Blended Learning", Icons.auto_awesome, isDark),

            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextWidget(
                      "Chairman of the Board of Directors",
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: isDark ? Colors.white : Colors.black,
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Image.asset(
                        "assets/images/message_chairman.png",
                        width: 200,
                        height: 100,
                        fit: BoxFit.contain,
                      ),
                    ),

                    TextWidget(
                      "His Excellency Dr. Ly Chheng",
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: isDark ? Colors.white : Colors.black,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 4),
                    Container(
                      height: 1.5,
                      width: 60,
                      color: AppColor.lightGold.withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(bool isDark) {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: BrandGradient.luxury,
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl:
                    "https://www.beltei.edu.kh/asset/img/university/app/dr_lychheng.jpg",
                fit: BoxFit.cover,
                width: 160,
                height: 160,
                errorWidget: (context, url, error) => Image.asset(
                  "assets/images/message_chairman.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          TextWidget(
            "MESSAGE FROM CHAIRMAN",
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return TextWidget(
      title,
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: const Color(0xFFB8860B),
    );
  }

  Widget _buildBodyText(String text, bool isDark) {
    return TextWidget(
      text,
      fontSize: 14,
      color: isDark ? Colors.grey[300] : Colors.black87,
      textAlign: TextAlign.justify,
    );
  }

  Widget _buildFacultiesGrid(bool isDark) {
    final List<Faculty> faculties = [
      Faculty(id: 1, name: "Business Administration"),
      Faculty(id: 2, name: "Finance and Banking"),
      Faculty(id: 3, name: "Economics"),
      Faculty(id: 4, name: "Law"),
      Faculty(id: 5, name: "Education Arts and Humanities"),
      Faculty(id: 6, name: "Tourism and Hospitality"),
      Faculty(id: 7, name: "IT and Science"),
      Faculty(id: 8, name: "Digital Technology"),
      Faculty(id: 9, name: "Engineering"),
      Faculty(id: 10, name: "Architecture"),
      Faculty(id: 11, name: "International Relations"),
      Faculty(id: 12, name: "Civil Aviation"),
      Faculty(id: 13, name: "Chinese"),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: faculties.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 50,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final faculty = faculties[index];
        return RawChip(
          key: ValueKey(faculty.id),
          label: Center(
            child: TextWidget(
              faculty.name,
              fontSize: 11,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.8)
                  : Colors.black87,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          backgroundColor: isDark ? Colors.grey[900] : Colors.grey[100],
          shape: StadiumBorder(
            side: BorderSide(color: AppColor.lightGold.withValues(alpha: 0.3)),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    CategoryDetailScreen(name: faculty.name, id: faculty.id),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBulletPoint(String text, IconData icon, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColor.lightGold),
          const SizedBox(width: 10),
          TextWidget(
            text,
            fontSize: 14,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ],
      ),
    );
  }
}

class CategoryDetailScreen extends StatelessWidget {
  final int id;
  final String name;

  const CategoryDetailScreen({super.key, required this.name, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.backgroundColor,
        leading: const BackButton(color: AppColor.white),
        title: TextWidget(
          name,
          color: AppColor.white,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/not-found.json',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
