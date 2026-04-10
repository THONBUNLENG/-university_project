import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../constants/app_color.dart';

class TuitionFeesScreen extends StatelessWidget {
  const TuitionFeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "Tuition Fees",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("1. National Program", isDark),
            const SizedBox(height: 16),
            _buildFeeTable(
              context: context,
              isDark: isDark,
              headerColor: const Color(0xFF1A237E),
              rows: [
                _FeeData("Associate Degrees", "\$ 380", "\$ 700"),
                _FeeData("Bachelor's Degrees", "\$ 380", "\$ 700"),
                _FeeData("Master's Degrees", "\$ 800", "\$ 1,500"),
                _FeeData("Doctoral Degrees", "\$ 1,300", "\$ 2,500"),
              ],
            ),

            const SizedBox(height: 32),
            _buildSectionHeader("2. International Program", isDark),
            const SizedBox(height: 16),
            _buildFeeTable(
              context: context,
              isDark: isDark,
              headerColor: isDark
                  ? const Color(0xFF8C711D)
                  : const Color(0xFFC5A02B),
              rows: [
                _FeeData("Associate Degrees", "\$ 550", "\$ 1000"),
                _FeeData("Bachelor's Degrees", "\$ 550", "\$ 1000"),
                _FeeData("Master's Degrees", "\$ 800", "\$ 1500"),
                _FeeData("Doctoral Degrees", "\$ 1,300", "\$ 2,500"),
              ],
            ),

            const SizedBox(height: 30),
            _buildIntakeCard(cardColor, "First Intake: 1st October", isDark),
            const SizedBox(height: 10),
            _buildIntakeCard(cardColor, "Second Intake: 1st February", isDark),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return TextWidget(
      title,
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: isDark ? AppColor. white: AppColor.black,
    );
  }

  Widget _buildFeeTable({
    required BuildContext context,
    required Color headerColor,
    required List<_FeeData> rows,
    required bool isDark,
  }) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? Colors.white12 : Colors.grey.withValues(alpha: 0.2),
        ),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(2),
          1: FlexColumnWidth(1),
          2: FlexColumnWidth(1),
        },
        children: [
          TableRow(
            decoration: BoxDecoration(color: headerColor),
            children: [
              _buildCell("Program", isDark, isHeader: true),
              _buildCell("Semester", isDark, isHeader: true),
              _buildCell("Year", isDark, isHeader: true),
            ],
          ),
          ...rows.map(
            (data) => TableRow(
              decoration: BoxDecoration(
                color: rows.indexOf(data).isEven
                    ? Colors.transparent
                    : (isDark
                          ? Colors.white.withValues(alpha: 0.02)
                          : Colors.black.withValues(alpha: 0.02)),
              ),
              children: [
                _buildCell(data.program, isDark),
                _buildCell(data.semester, isDark),
                _buildCell(data.year, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCell(String text, bool isDark, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Center(
        child: TextWidget(
          text,
          fontSize: isHeader ? 14 : 13,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.w500,
          color: isHeader
              ? Colors.white
              : (isDark ? Colors.white70 : Colors.black87),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildIntakeCard(Color cardColor, String text, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: TextWidget(
          text,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Colors.black87,
        ),
      ),
    );
  }
}

class _FeeData {
  final String program;
  final String semester;
  final String year;

  _FeeData(this.program, this.semester, this.year);
}
