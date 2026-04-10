import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../constants/app_color.dart';

class ProgramDegree {
  final String id;
  final String title;

  ProgramDegree({required this.id, required this.title});
}

class ProgramCategory {
  final String headerNumber;
  final String title;
  final String subtitle;
  final Color themeColor;
  final List<ProgramDegree> degrees;

  ProgramCategory({
    required this.headerNumber,
    required this.title,
    required this.subtitle,
    required this.themeColor,
    required this.degrees,
  });
}

class UniversityProgramsScreen extends StatelessWidget {
  const UniversityProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color titleColor = isDark ? Colors.white : const Color(0xFF2C3E50);

    final List<ProgramCategory> categories = [
      ProgramCategory(
        headerNumber: "I.",
        title: "National Programs",
        subtitle: "Bilingual Education = Khmer and English",
        themeColor: const Color(0xFF009688),
        degrees: [
          ProgramDegree(id: "1", title: "Associate Degrees"),
          ProgramDegree(id: "2", title: "Bachelor's Degrees"),
          ProgramDegree(id: "3", title: "Master's Degrees"),
          ProgramDegree(id: "4", title: "Doctoral Degrees"),
        ],
      ),
      ProgramCategory(
        headerNumber: "II.",
        title: "International Programs",
        subtitle: "Study with English 100%",
        themeColor: const Color(0xFF1976D2),
        degrees: [
          ProgramDegree(id: "1", title: "Associate Degrees"),
          ProgramDegree(id: "2", title: "Bachelor's Degrees"),
          ProgramDegree(id: "3", title: "Master's Degrees"),
          ProgramDegree(id: "4", title: "Doctoral Degrees"),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "BELTEI IU",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.1,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: categories.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: categories.length,
              itemBuilder: (context, index) => _buildProgramSection(
                context,
                categories[index],
                cardColor,
                titleColor,
                isDark,
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/lottie/not-found.json', width: 200, height: 200),
          const SizedBox(height: 16),
          TextWidget("No Programs Found", color: Colors.grey, fontSize: 16),
        ],
      ),
    );
  }

  Widget _buildProgramSection(
    BuildContext context,
    ProgramCategory category,
    Color cardBg,
    Color titleCol,
    bool isDark,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.school_rounded, size: 40, color: category.themeColor),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      "${category.headerNumber} ${category.title}",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: titleCol,
                    ),
                    TextWidget(
                      category.subtitle,
                      fontSize: 14,
                      color: isDark ? Colors.white70 : Colors.grey[700],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...category.degrees.map(
            (degree) => _buildDegreeButton(context, category, degree),
          ),
        ],
      ),
    );
  }

  Widget _buildDegreeButton(
    BuildContext context,
    ProgramCategory category,
    ProgramDegree degree,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: category.themeColor,
        borderRadius: BorderRadius.circular(12),
        elevation: 1,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    CategoryDetailScreen(category: category, degree: degree),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "${degree.id}. ${degree.title}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white,
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryDetailScreen extends StatelessWidget {
  final ProgramCategory category;
  final ProgramDegree degree;

  const CategoryDetailScreen({
    super.key,
    required this.category,
    required this.degree,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          degree.title,
          color: AppColor.lightGold,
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
            // TextWidget(
            //   "Program: ${category.title}",
            //   "No Programs Found",
            //   fontSize: 20,
            //   fontWeight: FontWeight.bold,
            // ),
            // const SizedBox(height: 8),
            // TextWidget(
            //   "Degree: ${degree.title}",
            //   fontSize: 16,
            //   color: Colors.grey[600],
            // ),
          ],
        ),
      ),
    );
  }
}
