import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'overview_screen.dart';

class ViewStatisticsScreen extends StatefulWidget {
  const ViewStatisticsScreen({super.key});

  static const Color teal = Color(0xFF0B99A3);

  @override
  State<ViewStatisticsScreen> createState() => _ViewStatisticsScreenState();
}

class _ViewStatisticsScreenState extends State<ViewStatisticsScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color scaffoldBg = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF7F7F7);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: Column(
        children: [
          const _AttendanceHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 0),
            child: Row(
              children: [
                _TabButton(
                  title: "Overview",
                  active: currentIndex == 0,
                  isDark: isDark,
                  onTap: () => setState(() => currentIndex = 0),
                ),
                const SizedBox(width: 28),
                _TabButton(
                  title: "Statistics",
                  active: currentIndex == 1,
                  isDark: isDark,
                  onTap: () => setState(() => currentIndex = 1),
                ),
              ],
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: currentIndex,
              children: [
                const OverviewBody(),
                _StatisticsBody(isDark: isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AttendanceHeader extends StatelessWidget {
  const _AttendanceHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        18,
        MediaQuery.of(context).padding.top + 12,
        18,
        14,
      ),
      color: ViewStatisticsScreen.teal,
      child: Row(
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
            onPressed: () => Navigator.pop(context),
          ),
           Expanded(
            child: TextWidget(
              "Attendance",
              textAlign: TextAlign.center,
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String title;
  final bool active;
  final bool isDark;
  final VoidCallback onTap;

  const _TabButton({
    required this.title,
    required this.active,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          TextWidget(
            title,
            color: active
                ? ViewStatisticsScreen.teal
                : (isDark ? Colors.white38 : Colors.black54),
            fontSize: 14,
            fontWeight: active ? FontWeight.w800 : FontWeight.w500,
          ),
          const SizedBox(height: 10),
          Container(
            width: 82,
            height: 2,
            color: active ? ViewStatisticsScreen.teal : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

class _StatisticsBody extends StatelessWidget {
  final bool isDark;

  const _StatisticsBody({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget(
            "Attendance Statistics",
            color: isDark ? Colors.white24 : Colors.black26,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 8),
          TextWidget(
            "Data Analytics",
            color: isDark ? Colors.white : const Color(0xFF222222),
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
          const SizedBox(height: 28),
          _BarChartMock(isDark: isDark),
          const SizedBox(height: 28),
          _StatisticGrid(isDark: isDark),
        ],
      ),
    );
  }
}

class _BarChartMock extends StatelessWidget {
  final bool isDark;

  const _BarChartMock({required this.isDark});

  @override
  Widget build(BuildContext context) {
    const double chartHeight = 230;
    const int maxValue = 80;
    final Color gridColor = isDark ? Colors.white10 : Colors.black12;
    final Color labelColor = isDark ? Colors.white38 : Colors.black38;

    return SizedBox(
      height: 300,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: chartHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                9,
                (i) => Text(
                  "${80 - (i * 10)}",
                  style: TextStyle(color: labelColor, fontSize: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  height: chartHeight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      9,
                      (_) => Container(height: 1, color: gridColor),
                    ),
                  ),
                ),
                SizedBox(
                  height: 300,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _Bar(
                        value: 80,
                        percent: "80.0%",
                        color: Colors.green,
                        maxHeight: chartHeight,
                        maxValue: maxValue,
                        isDark: isDark,
                      ),
                      _Bar(
                        value: 12,
                        percent: "12.0%",
                        color: Colors.redAccent,
                        maxHeight: chartHeight,
                        maxValue: maxValue,
                        isDark: isDark,
                      ),
                      _Bar(
                        value: 3,
                        percent: "3.0%",
                        color: Colors.amber,
                        maxHeight: chartHeight,
                        maxValue: maxValue,
                        isDark: isDark,
                      ),
                      _Bar(
                        value: 5,
                        percent: "5.0%",
                        color: Colors.blue,
                        maxHeight: chartHeight,
                        maxValue: maxValue,
                        isDark: isDark,
                      ),
                    ],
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

class _Bar extends StatelessWidget {
  final int value;
  final String percent;
  final Color color;
  final double maxHeight;
  final int maxValue;
  final bool isDark;

  const _Bar({
    required this.value,
    required this.percent,
    required this.color,
    required this.maxHeight,
    required this.maxValue,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final double barHeight = (value / maxValue) * maxHeight;

    return SizedBox(
      width: 50,
      height: 300,
      child: Column(
        children: [
          SizedBox(
            height: maxHeight,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 48,
                height: barHeight,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: isDark ? 0.8 : 1.0),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "$value",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : const Color(0xFF333333),
            ),
          ),
          Text(
            percent,
            style: TextStyle(
              color: isDark ? Colors.white38 : Colors.black45,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatisticGrid extends StatelessWidget {
  final bool isDark;

  const _StatisticGrid({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 2.25,
      children: [
        _StatCard("Present", "80", Icons.check_circle, Colors.green, isDark),
        _StatCard("Absent", "12", Icons.cancel, Colors.redAccent, isDark),
        _StatCard("Late", "03", Icons.access_time_filled, Colors.amber, isDark),
        _StatCard("Permission", "05", Icons.local_parking, Colors.blue, isDark),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool isDark;

  const _StatCard(this.title, this.value, this.icon, this.color, this.isDark);

  @override
  Widget build(BuildContext context) {
    final Color cardBg = isDark
        ? const Color(0xFF1E1E1E)
        : const Color(0xFFFBFDFF);
    final Color borderColor = isDark
        ? Colors.white10
        : Colors.blue.withValues(alpha: .09);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: isDark ? .2 : .12),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  title,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  color: isDark ? Colors.white38 : Colors.black26,
                  fontSize: 12,
                ),
                const SizedBox(height: 2),
                TextWidget(
                  value,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
