import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';

class ScheduleItem {
  final String label;
  final String timeRange;

  ScheduleItem(this.label, this.timeRange);
}

class DayTimeScreen extends StatelessWidget {
  const DayTimeScreen({super.key});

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
          "Day and time".tr,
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
            TextWidget(
              "1. Day and Time",
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 20),
            _buildScheduleTable(
              context,
              title: "Monday - Friday",
              items: [
                ScheduleItem("Morning", "08:00 AM - 11:15 AM"),
                ScheduleItem("Afternoon", "02:00 PM - 05:15 PM"),
                ScheduleItem("Evening", "05:30 PM - 08:30 PM"),
              ],
            ),

            const SizedBox(height: 25),
            _buildScheduleTable(
              context,
              title: "Saturday - Sunday",
              items: [
                ScheduleItem(
                  "Saturday",
                  "08:00 AM - 11:30 AM\n01:30 PM - 05:30 PM",
                ),
                ScheduleItem(
                  "Sunday",
                  "08:00 AM - 11:30 AM\n01:30 PM - 05:30 PM",
                ),
              ],
              isWeekend: true,
            ),

            const SizedBox(height: 30),
            _buildIntakeCard(cardColor, "First Intake: 1st October"),
            const SizedBox(height: 10),
            _buildIntakeCard(cardColor, "Second Intake: 1st February"),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleTable(
    BuildContext context, {
    required String title,
    required List<ScheduleItem> items,
    bool isWeekend = false,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const Color headerColor = Color(0xFF0096A6);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              color: headerColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Center(
                    child: TextWidget(
                      title,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(width: 1, height: 20, color: Colors.white24),
                Expanded(
                  child: Center(
                    child: TextWidget(
                      "Time",
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ...items.asMap().entries.map((entry) {
            int idx = entry.key;
            ScheduleItem item = entry.value;
            bool isEven = idx % 2 != 0;

            return Container(
              color: isEven
                  ? (isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : const Color(0xFFF2F2F2))
                  : Colors.transparent,
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        item.label,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 30,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        item.timeRange,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildIntakeCard(Color cardColor, String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: TextWidget(text, fontSize: 15, fontWeight: FontWeight.w500),
      ),
    );
  }
}
