import 'package:flutter/material.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/attendance/system_data_analysis.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/attendance/view_statistics_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class AttendanceStudentScreen extends StatefulWidget {
  const AttendanceStudentScreen({super.key});

  @override
  State<AttendanceStudentScreen> createState() =>
      _AttendanceStudentScreenState();
}

class _AttendanceStudentScreenState extends State<AttendanceStudentScreen> {
  bool _isExpanded = false;

  void _handleToggle() {
    setState(() => _isExpanded = !_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color scaffoldBg = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF5F7F9);
    final Color textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Column(
        children: [
          _Header(
            isExpanded: _isExpanded,
            onToggle: _handleToggle,
            isDark: isDark,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    "Total attendance in the subject of System Data Analysis",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white70 : Colors.black,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: SummaryCard(
                          "Presence",
                          "20",
                          Colors.green,
                          isDark,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SummaryCard("Absent", "01", Colors.red, isDark),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SummaryCard("Late", "01", Colors.orange, isDark),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SummaryCard("Law", "01", Colors.blue, isDark),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget(
                        "Your presence",
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: textColor,
                      ),
                      const StatisticButton(),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ScheduleBox(
                    isDark: isDark,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SystemDataAnalysisScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  AnimatedCrossFade(
                    duration: const Duration(milliseconds: 300),
                    crossFadeState: _isExpanded
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    firstChild: const SizedBox(width: double.infinity),
                    secondChild: MajorSelectionBox(isDark: isDark),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final bool isExpanded;
  final VoidCallback onToggle;
  final bool isDark;

  const _Header({
    required this.isExpanded,
    required this.onToggle,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        18,
        MediaQuery.of(context).padding.top + 10,
        18,
        25,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF005A63) : const Color(0xFF007A87),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: onToggle,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextWidget(
                        "Software Engineering",
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(width: 18),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 20),
          TextWidget(
            "Student attendance date",
            color: Colors.white70,
            fontSize: 13,
          ),
          const SizedBox(height: 4),
          TextWidget(
            "Friday, October 31, 2025",
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final bool isDark;

  const SummaryCard(
    this.title,
    this.value,
    this.color,
    this.isDark, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: isDark
            ? color.withValues(alpha: 0.15)
            : color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.30)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextWidget(
            title,
            fontSize: 10,
            color: isDark ? Colors.white60 : Colors.black45,
          ),
          const SizedBox(height: 6),
          TextWidget(
            value,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: isDark ? Colors.white : Colors.black,
          ),
        ],
      ),
    );
  }
}

class ScheduleBox extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isDark;

  const ScheduleBox({super.key, this.onTap, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark
                ? Colors.white10
                : Colors.black.withValues(alpha: 0.05),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextWidget(
                    "System Data Analysis",
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.black26,
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextWidget(
              "Session: Afternoon, Room: 220",
              fontSize: 12,
              color: isDark ? Colors.white54 : Colors.black45,
            ),
            const SizedBox(height: 12),
            ScheduleItem("Time 1", "07:20 AM", "09:30 AM", isDark),
            const SizedBox(height: 10),
            ScheduleItem("Time 2", "09:45 AM", "11:15 AM", isDark),
          ],
        ),
      ),
    );
  }
}

class ScheduleItem extends StatelessWidget {
  final String title;
  final String start;
  final String end;
  final bool isDark;

  const ScheduleItem(
    this.title,
    this.start,
    this.end,
    this.isDark, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? Colors.black26 : const Color(0xFFFBFDFF),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.blue.withValues(alpha: isDark ? 0.2 : 0.08),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(
                title,
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: isDark ? Colors.white : Colors.black,
              ),
              _statusBadge("Presence", Colors.green),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _timeChip("Scan in", start, isDark)),
              const SizedBox(width: 8),
              Expanded(child: _timeChip("Scan out", end, isDark)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: color, size: 13),
          const SizedBox(width: 3),
          TextWidget(
            text,
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }

  Widget _timeChip(String label, String time, bool isDark) {
    return Container(
      height: 25,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: isDark ? 0.2 : 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextWidget(
        "$label: $time",
        color: isDark ? Colors.lightBlueAccent : Colors.blue,
        fontSize: 10,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class MajorSelectionBox extends StatefulWidget {
  final bool isDark;

  const MajorSelectionBox({super.key, required this.isDark});

  @override
  State<MajorSelectionBox> createState() => _MajorSelectionBoxState();
}

class _MajorSelectionBoxState extends State<MajorSelectionBox> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: widget.isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            "Choose a skill",
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: widget.isDark ? Colors.white : Colors.black,
          ),
          const SizedBox(height: 14),
          _majorItem(
            0,
            "Software Engineering Department",
            "Year 4 | Semester 2",
            "Morning Shift",
          ),
          Divider(
            height: 24,
            color: widget.isDark ? Colors.white10 : const Color(0xFFF1F1F1),
          ),
          _majorItem(
            1,
            "English Teaching Department",
            "Year 4 | Semester 2",
            "Afternoon Shift",
          ),
        ],
      ),
    );
  }

  Widget _majorItem(int index, String title, String sub, String shift) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => selectedIndex = index),
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  title,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: widget.isDark ? Colors.white : Colors.black,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _tag(sub, Colors.blue),
                    const SizedBox(width: 6),
                    _tag(shift, Colors.orange),
                  ],
                ),
              ],
            ),
          ),
          if (isSelected)
            _selectedIndicator()
          else
            Icon(
              Icons.circle_outlined,
              color: widget.isDark
                  ? Colors.white24
                  : Colors.grey.withValues(alpha: 0.3),
              size: 20,
            ),
        ],
      ),
    );
  }

  Widget _selectedIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 14),
          const SizedBox(width: 4),
          TextWidget("Selected", color: Colors.green, fontSize: 12),
        ],
      ),
    );
  }

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: widget.isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: TextWidget(
        text,
        color: color,
        fontSize: 10,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class StatisticButton extends StatelessWidget {
  const StatisticButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(7),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ViewStatisticsScreen()),
        );
      },
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 13),
        decoration: BoxDecoration(
          color: const Color(0xFF0D47A1),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          children: [
            Icon(Icons.bar_chart_rounded, color: Colors.white, size: 18),
            SizedBox(width: 6),
            TextWidget(
              "Presence Report",
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
