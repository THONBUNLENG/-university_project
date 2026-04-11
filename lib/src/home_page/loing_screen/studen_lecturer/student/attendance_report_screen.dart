import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/home_screen.dart';

import 'attendancedaily_report_screen.dart';

// ============================================================
// MODELS (រក្សាតាមទម្រង់ដើមរបស់អ្នក)
// ============================================================

class SubjectReport {
  final String subjectName;
  final String teacher;
  final int absentCount;
  final int permissionCount;
  final double attendancePercent;
  const SubjectReport({
    required this.subjectName,
    required this.teacher,
    required this.absentCount,
    required this.permissionCount,
    required this.attendancePercent,
  });
}

class AttendanceSummary {
  final int present;
  final int absent;
  final int late;
  final int permission;
  const AttendanceSummary({
    required this.present,
    required this.absent,
    required this.late,
    required this.permission,
  });
  int get total => present + absent + late + permission;
}

// ============================================================
// SCREEN — Attendance Report (UI Enhanced)
// ============================================================

class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Color primaryColor = const Color(0xFF1E7A6E);

  final List<SubjectReport> subjects = const [
    SubjectReport(subjectName: 'ភាសាសរសេរកម្មវិធី ២', teacher: 'លោក ត្រូន លីមហ័ន', absentCount: 5, permissionCount: 5, attendancePercent: 78),
    SubjectReport(subjectName: 'ការគ្រប់គ្រងប្រព័ន្ធព័ត៌មាន', teacher: 'លោក ជោស ប្លរ', absentCount: 1, permissionCount: 0, attendancePercent: 98),
    SubjectReport(subjectName: 'ការគ្រប់គ្រងអង្គភាព', teacher: 'លោក ០ប ជង', absentCount: 1, permissionCount: 2, attendancePercent: 90),
    SubjectReport(subjectName: 'របាយការណ៍ស្រាវជ្រាវ', teacher: 'លោក ។ ជំ', absentCount: 0, permissionCount: 2, attendancePercent: 94),
  ];

  final AttendanceSummary summary = const AttendanceSummary(present: 80, absent: 12, late: 3, permission: 5);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('របាយការណ៍វត្តមាន',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 12), // បន្ថែមគម្លាតសងខាង និងខាងក្រោម
            padding: const EdgeInsets.all(4), // បន្ថែម Padding តិចៗដើម្បីឱ្យ Indicator រត់ក្នុងប្រអប់
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1), // ពណ៌ផ្ទៃខាងក្រោយ TabBar រាងស្រអាប់តិចៗ
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              // កំណត់ឱ្យ Indicator មានទំហំប៉ុន Tab នីមួយៗ
              indicatorSize: TabBarIndicatorSize.tab,
              // រចនា Indicator ឱ្យមានរាងមូល និងពណ៌សស្អាត
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              labelColor: primaryColor, // ពណ៌អក្សរពេលចុចជ្រើសរើស
              unselectedLabelColor: Colors.white, // ពណ៌អក្សរពេលមិនទាន់ចុច
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                fontFamily: 'Kantumruy Pro', // ប្រសិនបើអ្នកមាន Font ខ្មែរ
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 14,
              ),
              // លុបបន្ទាត់ Divider ខាងក្រោម TabBar ចោល
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: 'តាមមុខវិជ្ជា'),
                Tab(text: 'សង្ខេបជារួម'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _SubjectTab(subjects: subjects),
          _ChartTab(summary: summary),
        ],
      ),
    );
  }
}

// ============================================================
// TAB 1 — By Subject (Enhanced UI)
// ============================================================

class _SubjectTab extends StatelessWidget {
  final List<SubjectReport> subjects;
  const _SubjectTab({required this.subjects});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('សង្ខេបវត្តមានតាមមុខវិជ្ជា', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text('ថ្នាក់ វិស្វករជំនាញ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              ],
            ),
            Icon(Icons.filter_list_rounded, color: Colors.grey[400]),
          ],
        ),
        const SizedBox(height: 20),
        ...subjects.map((s) => _SubjectCard(subject: s)),
      ],
    );
  }
}

class _SubjectCard extends StatelessWidget {
  final SubjectReport subject;
  const _SubjectCard({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4)
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                    subject.subjectName,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B)
                    )
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: (subject.attendancePercent >= 80 ? Colors.green : Colors.orange).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                    '${subject.attendancePercent.toInt()}%',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: subject.attendancePercent >= 80 ? Colors.green : Colors.orange
                    )
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('គ្រូបង្រៀន: ${subject.teacher}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 16),

          // រៀបចំ Row ខាងក្រោមឱ្យមានប៊ូតុងនៅខាងស្តាំ
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // បរិយាយ៖ បំបែកស្ថិតិទៅឆ្វេង ប៊ូតុងទៅស្តាំ
            children: [
              Row(
                children: [
                  _StatMiniBox(label: 'អវត្តមាន', value: subject.absentCount, color: Colors.red),
                  const SizedBox(width: 12),
                  _StatMiniBox(label: 'សុំច្បាប់', value: subject.permissionCount, color: Colors.blue),
                ],
              ),

              SizedBox(
                height: 32,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>AttendanceDailyReportScreen()));
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFF1E7A6E).withOpacity(0.1),
                    foregroundColor: const Color(0xFF1E7A6E),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    children: const [
                      Text('លម្អិត', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward_ios_rounded, size: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatMiniBox extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _StatMiniBox({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8, height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text('$label: ', style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(value.toString().padLeft(2, '0'), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
      ],
    );
  }
}

// ============================================================
// TAB 2 — Chart / Summary (Enhanced UI)
// ============================================================

class _ChartTab extends StatelessWidget {
  final AttendanceSummary summary;
  const _ChartTab({required this.summary});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('របាយការណ៍សង្ខេបជារួម', style: TextStyle(fontSize: 12, color: Colors.grey)),
        const Text('ឆមាសទី ១ - ២០២៤', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10)),
            ],
          ),
          child: Column(
            children: [
              const Text('តារាងវត្តមានសរុប', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
              const SizedBox(height: 20),
              SizedBox(
                height: 220,
                child: _AttendanceBarChart(summary: summary),
              ),
              const SizedBox(height: 24),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.2,
                children: [
                  _SummaryItem(label: 'វត្តមាន', value: summary.present, color: Colors.green, icon: Icons.check_circle_outline),
                  _SummaryItem(label: 'អវត្តមាន', value: summary.absent, color: Colors.red, icon: Icons.highlight_off),
                  _SummaryItem(label: 'យឺត', value: summary.late, color: Colors.orange, icon: Icons.history_toggle_off),
                  _SummaryItem(label: 'សុំច្បាប់', value: summary.permission, color: Colors.blue, icon: Icons.assignment_outlined),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  final IconData icon;
  const _SummaryItem({required this.label, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
              Text(value.toString().padLeft(2, '0'),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CUSTOM BAR CHART (Modern Look)
// ============================================================

class _AttendanceBarChart extends StatelessWidget {
  final AttendanceSummary summary;
  const _AttendanceBarChart({required this.summary});

  @override
  Widget build(BuildContext context) {
    final data = [
      _BarData(value: summary.present, color: Colors.green, label: 'វត្តមាន'),
      _BarData(value: summary.absent, color: Colors.red, label: 'អវត្តមាន'),
      _BarData(value: summary.late, color: Colors.orange, label: 'យឺត'),
      _BarData(value: summary.permission, color: Colors.blue, label: 'សុំច្បាប់'),
    ];
    return CustomPaint(painter: _BarChartPainter(data: data, maxValue: 100), child: Container());
  }
}

class _BarData {
  final int value;
  final Color color;
  final String label;
  _BarData({required this.value, required this.color, required this.label});
}

class _BarChartPainter extends CustomPainter {
  final List<_BarData> data;
  final int maxValue;
  _BarChartPainter({required this.data, required this.maxValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final gridPaint = Paint()..color = Colors.grey.withOpacity(0.1)..strokeWidth = 1;

    final double chartH = size.height - 30;
    final double chartW = size.width;
    final double barWidth = 35;
    final double space = chartW / data.length;

    // Draw horizontal grids
    for (int i = 0; i <= 4; i++) {
      double y = chartH - (i * chartH / 4);
      canvas.drawLine(Offset(0, y), Offset(chartW, y), gridPaint);
    }

    for (int i = 0; i < data.length; i++) {
      final d = data[i];
      final barHeight = (d.value / maxValue) * chartH;
      final x = (i * space) + (space - barWidth) / 2;
      final y = chartH - barHeight;

      // Draw Bar with Gradient-like look
      paint.color = d.color.withOpacity(0.8);
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x, y, barWidth, barHeight),
          topLeft: const Radius.circular(6), topRight: const Radius.circular(6),
        ),
        paint,
      );

      // Label below bar
      TextPainter(
        text: TextSpan(text: d.label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
        textDirection: TextDirection.ltr,
      )..layout(minWidth: 0, maxWidth: space)..paint(canvas, Offset(x + (barWidth/2) - 15, chartH + 8));

      // Value above bar
      TextPainter(
        text: TextSpan(text: '${d.value}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: d.color)),
        textDirection: TextDirection.ltr,
      )..layout()..paint(canvas, Offset(x + (barWidth/2) - 8, y - 18));
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}