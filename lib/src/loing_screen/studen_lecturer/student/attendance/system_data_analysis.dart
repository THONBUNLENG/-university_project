import 'package:flutter/material.dart';
import 'package:school_app/constants/app_color.dart';
import 'package:school_app/widget_cus/text_widget.dart';

enum AttendanceStatus { present, absent, late, permission }

class AttendanceRecord {
  final String date;
  final String? startTime1;
  final String? endTime1;
  final String? startTime2;
  final String? endTime2;
  final AttendanceStatus status;

  AttendanceRecord({
    required this.date,
    this.startTime1,
    this.endTime1,
    this.startTime2,
    this.endTime2,
    required this.status,
  });
}

final List<AttendanceRecord> records = [
  AttendanceRecord(
    date: "31-10-2024",
    startTime1: "7:20Am",
    endTime1: "9:30Am",
    startTime2: "9:45Am",
    endTime2: "11:10Am",
    status: AttendanceStatus.present,
  ),
  AttendanceRecord(date: "30-10-2024", status: AttendanceStatus.absent),
  AttendanceRecord(
    date: "29-10-2024",
    startTime1: "7:20Am",
    endTime1: "9:30Am",
    startTime2: "9:45Am",
    endTime2: "11:10Am",
    status: AttendanceStatus.present,
  ),
  AttendanceRecord(
    date: "28-10-2024",
    startTime1: "8:20Am",
    endTime1: "9:30Am",
    startTime2: "9:45Am",
    endTime2: "11:10Am",
    status: AttendanceStatus.late,
  ),
  AttendanceRecord(date: "25-10-2024", status: AttendanceStatus.permission),
];

class SystemDataAnalysisScreen extends StatelessWidget {
  const SystemDataAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color tealTheme = isDark
        ? const Color(0xFF006064)
        : const Color(0xFF0097A7);
    final Color scaffoldBg = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F8F8);
    final Color cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      backgroundColor: tealTheme,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: TextWidget(
          "Presence Report",
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 15),
              decoration: BoxDecoration(
                color: scaffoldBg,
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      _buildTopHeader(context, isDark),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 8,
                              ),
                              child: TextWidget(
                                "Your Presence",
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF333333),
                              ),
                            ),
                            _buildAttendanceTable(isDark, cardBg),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopHeader(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 15),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      "Summary of attendance for subjects",
                      color: isDark ? Colors.white38 : Colors.grey,
                      fontSize: 13,
                    ),
                    const SizedBox(height: 6),
                    TextWidget(
                      "Python Programming Languages 2",
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ],
                ),
              ),
              _buildSetButton(),
            ],
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              _statusCard(
                "Presence",
                "20",
                const Color(0xFFE8F5E9),
                Colors.green,
                isDark,
              ),
              const SizedBox(width: 8),
              _statusCard(
                "Absent",
                "05",
                const Color(0xFFFFEBEE),
                Colors.red,
                isDark,
              ),
              const SizedBox(width: 8),
              _statusCard(
                "Late",
                "01",
                const Color(0xFFFFF3E0),
                Colors.orange,
                isDark,
              ),
              const SizedBox(width: 8),
              _statusCard(
                "Law",
                "05",
                const Color(0xFFE3F2FD),
                Colors.blue,
                isDark,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSetButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E88E5),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E88E5).withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_month, color: Colors.white, size: 20),
          SizedBox(width: 6),
          TextWidget(
            "Set",
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ],
      ),
    );
  }

  Widget _statusCard(
    String label,
    String count,
    Color bgColor,
    Color textColor,
    bool isDark,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: isDark ? textColor.withValues(alpha: 0.12) : bgColor,
          borderRadius: BorderRadius.circular(12),
          border: isDark
              ? Border.all(color: textColor.withValues(alpha: 0.1))
              : null,
        ),
        child: Column(
          children: [
            TextWidget(
              label,
              textAlign: TextAlign.center,
              color: isDark
                  ? Colors.white70
                  : AppColor.black.withValues(alpha: 0.7),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 4),
            TextWidget(
              count,
              color: isDark ? textColor : AppColor.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttendanceTable(bool isDark, Color cardBg) {
    final Color headerTextColor = isDark ? Colors.white70 : Colors.black87;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
            child: Row(
              children: [
                _tableHeaderCell("Date", 3, headerTextColor),
                _tableHeaderCell("1st Hour", 3, headerTextColor),
                _tableHeaderCell("2nd Hour", 3, headerTextColor),
                _tableHeaderCell("Status", 3, headerTextColor),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: isDark ? Colors.white10 : const Color(0xFFF1F1F1),
          ),
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: records.length,
            itemBuilder: (context, index) {
              return _buildAttendanceRow(
                records[index],
                index % 2 == 0,
                isDark,
                cardBg,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _tableHeaderCell(String text, int flex, Color color) {
    return Expanded(
      flex: flex,
      child: Center(
        child: TextWidget(
          text,
          fontWeight: FontWeight.w800,
          fontSize: 12,
          color: color,
        ),
      ),
    );
  }

  Widget _buildAttendanceRow(
    AttendanceRecord record,
    bool isEven,
    bool isDark,
    Color cardBg,
  ) {
    final statusData = _getStatusInfo(record.status);
    final Color rowColor = isEven
        ? cardBg
        : (isDark
              ? Colors.white.withValues(alpha: 0.02)
              : const Color(0xFFFAFAFA));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      color: rowColor,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: TextWidget(
              record.date,
              fontSize: 12,
              color: isDark ? Colors.white60 : Colors.black54,
            ),
          ),
          _timeColumn(record.startTime1, record.endTime1, isDark),
          _timeColumn(record.startTime2, record.endTime2, isDark),
          Expanded(
            flex: 3,
            child: Center(
              child: Container(
                width: 72,
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: statusData.color.withValues(alpha: isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: TextWidget(
                    statusData.text,
                    color: isDark
                        ? _getBrighterColor(statusData.color)
                        : statusData.color,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeColumn(String? start, String? end, bool isDark) {
    return Expanded(
      flex: 3,
      child: Center(
        child: start != null
            ? Column(
                children: [
                  TextWidget(
                    start,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                  TextWidget(
                    end!,
                    fontSize: 10,
                    color: isDark ? Colors.white38 : Colors.grey,
                  ),
                ],
              )
            : Text(
                "-",
                style: TextStyle(color: isDark ? Colors.white12 : Colors.grey),
              ),
      ),
    );
  }

  _StatusInfo _getStatusInfo(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return _StatusInfo(Colors.green, "Present");
      case AttendanceStatus.absent:
        return _StatusInfo(Colors.red, "Absent");
      case AttendanceStatus.late:
        return _StatusInfo(Colors.orange, "Late");
      case AttendanceStatus.permission:
        return _StatusInfo(Colors.blue, "Law");
    }
  }

  Color _getBrighterColor(Color c) =>
      HSLColor.fromColor(c).withLightness(0.7).toColor();
}

class _StatusInfo {
  final Color color;
  final String text;

  _StatusInfo(this.color, this.text);
}



