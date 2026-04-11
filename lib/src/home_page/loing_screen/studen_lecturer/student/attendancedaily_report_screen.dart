import 'package:flutter/material.dart';

// ============================================================
// DATA MODELS
// ============================================================

class DailyAttendanceRecord {
  final String date;
  final String? session1CheckIn;
  final String? session1CheckOut;
  final String? session2CheckIn;
  final String? session2CheckOut;
  final String status; // 'present', 'absent', 'late', 'permission'

  const DailyAttendanceRecord({
    required this.date,
    this.session1CheckIn,
    this.session1CheckOut,
    this.session2CheckIn,
    this.session2CheckOut,
    required this.status,
  });
}

// ============================================================
// SCREEN — Daily Attendance Report
// ============================================================

class AttendanceDailyReportScreen extends StatefulWidget {
  const AttendanceDailyReportScreen({super.key});

  @override
  State<AttendanceDailyReportScreen> createState() =>
      _AttendanceDailyReportScreenState();
}

class _AttendanceDailyReportScreenState
    extends State<AttendanceDailyReportScreen> {
  DateTime _selectedMonth = DateTime(2024, 10);

  // Sample data — replace with API call
  final String subjectName = 'ភាសាសរសេរកម្មវិធីជំជំជំ ២';

  final List<DailyAttendanceRecord> records = const [
    DailyAttendanceRecord(
      date: '31-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '30-10-2024',
      status: 'absent',
    ),
    DailyAttendanceRecord(
      date: '29-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '28-10-2024',
      session1CheckIn: '8:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'late',
    ),
    DailyAttendanceRecord(
      date: '27-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '26-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '25-10-2024',
      status: 'permission',
    ),
    DailyAttendanceRecord(
      date: '24-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '23-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '22-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '21-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
    DailyAttendanceRecord(
      date: '20-10-2024',
      session1CheckIn: '7:20Am',
      session1CheckOut: '9:30Am',
      session2CheckIn: '9:45Am',
      session2CheckOut: '11:10Am',
      status: 'present',
    ),
  ];

  int get presentCount =>
      records.where((r) => r.status == 'present').length;
  int get absentCount =>
      records.where((r) => r.status == 'absent').length;
  int get lateCount =>
      records.where((r) => r.status == 'late').length;
  int get permissionCount =>
      records.where((r) => r.status == 'permission').length;

  Future<void> _pickMonth() async {
    // Show month picker dialog
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (_) => _MonthPickerDialog(initial: _selectedMonth),
    );
    if (picked != null) {
      setState(() => _selectedMonth = picked);
      // TODO: Fetch records for the selected month from API
    }
  }

  String get _monthLabel {
    const months = [
      'មករា', 'កុម្ភៈ', 'មីនា', 'មេសា', 'ឧសភា', 'មិថុនា',
      'កក្កដា', 'សីហា', 'កញ្ញា', 'តុលា', 'វិច្ឆិកា', 'ធ្នូ'
    ];
    return '${months[_selectedMonth.month - 1]} ${_selectedMonth.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'របាយការណ៍វត្តមាន',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'សង្ខេបវត្តមានសម្រាប់មុខវិជ្ជា',
                            style: TextStyle(
                                fontSize: 10, color: Color(0xFF888888)),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            subjectName,
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1A1A1A)),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _pickMonth,
                      icon: const Icon(Icons.calendar_month, size: 14),
                      label: const Text('កំណត់',
                          style: TextStyle(fontSize: 11)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E7A6E),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    _StatCard(
                        label: 'វត្តមាន',
                        value: presentCount,
                        bg: const Color(0xFFE8F7F3)),
                    const SizedBox(width: 8),
                    _StatCard(
                        label: 'អវត្តមាន',
                        value: absentCount,
                        bg: const Color(0xFFFEF0EE)),
                    const SizedBox(width: 8),
                    _StatCard(
                        label: 'មកយឺត',
                        value: lateCount,
                        bg: const Color(0xFFFFF8E6)),
                    const SizedBox(width: 8),
                    _StatCard(
                        label: 'សុំច្បាប់',
                        value: permissionCount,
                        bg: const Color(0xFFEEF2FF)),
                  ],
                ),
                const SizedBox(height: 16),

                const Text(
                  'វត្តមានរបស់អ្នក',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A)),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // Table
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Column(
                children: [
                  // Table header
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1),
                      ),
                    ),
                    child: Row(
                      children: const [
                        Expanded(
                          flex: 3,
                          child: Text('កាលបរិច្ឆេទ',
                              style: TextStyle(
                                  fontSize: 10, color: Color(0xFF888888), fontWeight: FontWeight.w500)),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text('វេនទី ១',
                              style: TextStyle(
                                  fontSize: 10, color: Color(0xFF888888), fontWeight: FontWeight.w500)),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text('វេនទី ២',
                              style: TextStyle(
                                  fontSize: 10, color: Color(0xFF888888), fontWeight: FontWeight.w500)),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text('ស្ថានភាព',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 10, color: Color(0xFF888888), fontWeight: FontWeight.w500)),
                        ),
                      ],
                    ),
                  ),

                  // Table rows
                  ...records.map((r) => _AttendanceRow(record: r)),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// WIDGETS
// ============================================================

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color bg;

  const _StatCard(
      {required this.label, required this.value, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration:
        BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Text(
              value.toString().padLeft(2, '0'),
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A)),
            ),
            const SizedBox(height: 2),
            Text(label,
                style:
                const TextStyle(fontSize: 9, color: Color(0xFF888888))),
          ],
        ),
      ),
    );
  }
}

class _AttendanceRow extends StatelessWidget {
  final DailyAttendanceRecord record;

  const _AttendanceRow({required this.record});

  String get _session1Text {
    if (record.session1CheckIn == null) return '-';
    return '${record.session1CheckIn}\n${record.session1CheckOut}';
  }

  String get _session2Text {
    if (record.session2CheckIn == null) return '-';
    return '${record.session2CheckIn}\n${record.session2CheckOut}';
  }

  Color get _badgeBg {
    switch (record.status) {
      case 'present': return const Color(0xFFE8F7F3);
      case 'absent': return const Color(0xFFFEF0EE);
      case 'late': return const Color(0xFFFFF8E6);
      case 'permission': return const Color(0xFFEEF2FF);
      default: return const Color(0xFFF0F0F0);
    }
  }

  Color get _badgeFg {
    switch (record.status) {
      case 'present': return const Color(0xFF0F6E56);
      case 'absent': return const Color(0xFFB91C1C);
      case 'late': return const Color(0xFF92400E);
      case 'permission': return const Color(0xFF1849A9);
      default: return const Color(0xFF555555);
    }
  }

  String get _badgeLabel {
    switch (record.status) {
      case 'present': return 'វត្តមាន';
      case 'absent': return 'អវត្តមាន';
      case 'late': return 'មកយឺត';
      case 'permission': return 'សុំច្បាប់';
      default: return '-';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFF0F0F0), width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Text(
              record.date,
              style: const TextStyle(fontSize: 10, color: Color(0xFF444444)),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              _session1Text,
              style: const TextStyle(
                  fontSize: 10, color: Color(0xFF444444), height: 1.5),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              _session2Text,
              style: const TextStyle(
                  fontSize: 10, color: Color(0xFF444444), height: 1.5),
            ),
          ),
          Expanded(
            flex: 3,
            child: Center(
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _badgeBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _badgeLabel,
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: _badgeFg),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// MONTH PICKER DIALOG
// ============================================================

class _MonthPickerDialog extends StatefulWidget {
  final DateTime initial;

  const _MonthPickerDialog({required this.initial});

  @override
  State<_MonthPickerDialog> createState() => _MonthPickerDialogState();
}

class _MonthPickerDialogState extends State<_MonthPickerDialog> {
  late int _selectedYear;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.initial.year;
    _selectedMonth = widget.initial.month;
  }

  static const _months = [
    'មករា', 'កុម្ភៈ', 'មីនា', 'មេសា',
    'ឧសភា', 'មិថុនា', 'កក្កដា', 'សីហា',
    'កញ្ញា', 'តុលា', 'វិច្ឆិកា', 'ធ្នូ'
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'ជ្រើសរើសខែ',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A)),
            ),
            const SizedBox(height: 16),

            // Year selector
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () =>
                      setState(() => _selectedYear--),
                ),
                Text(
                  '$_selectedYear',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () =>
                      setState(() => _selectedYear++),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Month grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 2.2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 12,
              itemBuilder: (_, i) {
                final isSelected = _selectedMonth == i + 1;
                return GestureDetector(
                  onTap: () => setState(() => _selectedMonth = i + 1),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF1E7A6E)
                          : const Color(0xFFF0F4F7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _months[i],
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF444444),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFDDDDDD)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('បោះបង់',
                        style: TextStyle(color: Color(0xFF555555))),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(
                        context,
                        DateTime(_selectedYear, _selectedMonth)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E7A6E),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                    child: const Text('យល់ព្រម'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}