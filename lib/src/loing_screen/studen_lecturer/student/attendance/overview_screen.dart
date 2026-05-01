import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class OverviewBody extends StatelessWidget {
  const OverviewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color subTextColor = isDark ? Colors.white38 : Colors.black38;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            "Attendance Overview",
            color: subTextColor,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 6),
          TextWidget(
            "All Subjects",
            fontSize: 17,
            fontWeight: FontWeight.w900,
            color: textColor,
          ),
          const SizedBox(height: 16),
          OverviewCard(
            title: "Data Structure II",
            subtitle: "Teacher: John Doe",
            absent: "05",
            permission: "05",
            percent: "78%",
            isDark: isDark,
          ),
          const SizedBox(height: 14),
          OverviewCard(
            title: "Computer Network",
            subtitle: "Teacher: Smith",
            absent: "01",
            permission: "00",
            percent: "98%",
            isDark: isDark,
          ),
          const SizedBox(height: 14),
          OverviewCard(
            title: "Mobile Application",
            subtitle: "Teacher: David",
            absent: "01",
            permission: "02",
            percent: "90%",
            isDark: isDark,
          ),
          const SizedBox(height: 14),
          OverviewCard(
            title: "Software Engineering",
            subtitle: "Teacher: Anna",
            absent: "00",
            permission: "02",
            percent: "94%",
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}

class OverviewCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String absent;
  final String permission;
  final String percent;
  final bool isDark;

  const OverviewCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.absent,
    required this.permission,
    required this.percent,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // 2. Dynamic Card Styling
    final Color cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color innerBg = isDark ? Colors.black26 : const Color(0xFFF5F7FA);
    final Color borderColor = isDark
        ? Colors.white10
        : Colors.blue.withValues(alpha: .08);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: isDark
            ? []
            : [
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
          TextWidget(
            title,
            fontWeight: FontWeight.w900,
            fontSize: 14,
            color: isDark ? Colors.white : Colors.black,
          ),
          const SizedBox(height: 6),
          TextWidget(
            subtitle,
            color: isDark ? Colors.white38 : Colors.black38,
            fontSize: 12,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            decoration: BoxDecoration(
              color: innerBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _MiniStat(
                    icon: Icons.close,
                    color: Colors.redAccent,
                    label: "Absent",
                    value: absent,
                    isDark: isDark,
                  ),
                ),
                Expanded(
                  child: _MiniStat(
                    icon: Icons.local_parking,
                    color: Colors.blueAccent,
                    label: "Permission",
                    value: permission,
                    isDark: isDark,
                  ),
                ),
                Expanded(
                  child: _MiniStat(
                    icon: Icons.percent,
                    color: Colors.greenAccent,
                    label: "Rate",
                    value: percent,
                    isDark: isDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final bool isDark;

  const _MiniStat({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withValues(alpha: isDark ? .2 : .15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                label,
                overflow: TextOverflow.ellipsis,
                fontSize: 10,
                color: isDark ? Colors.white38 : Colors.black38,
              ),
              TextWidget(
                value,
                fontWeight: FontWeight.w900,
                fontSize: 13,
                color: isDark ? Colors.white : Colors.black,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
