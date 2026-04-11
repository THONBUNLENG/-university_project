import 'package:flutter/material.dart';
import 'Attendance_report_screen.dart';

// --- Data Models (រក្សាតាមទម្រង់ដើម) ---
class SessionRecord {
  final String name; final String checkIn; final String checkOut; final String status;
  const SessionRecord({required this.name, required this.checkIn, required this.checkOut, required this.status});
}

class SubjectRecord {
  final String subjectName; final String teacher; final String group; final List<SessionRecord> sessions;
  const SubjectRecord({required this.subjectName, required this.teacher, required this.group, required this.sessions});
}

class StudentAttendance {
  final String name; final String section; final String group; final String status;
  const StudentAttendance({required this.name, required this.section, required this.group, required this.status});
}

class AttendanceDetailScreen extends StatefulWidget {
  const AttendanceDetailScreen({super.key});

  @override
  State<AttendanceDetailScreen> createState() => _AttendanceDetailScreenState();
}

class _AttendanceDetailScreenState extends State<AttendanceDetailScreen> {
  final Color primaryColor = const Color(0xFF1E7A6E);
  final Color scaffoldBg = const Color(0xFFF1F5F9); // ប្តូរពណ៌ផ្ទៃក្រោយឱ្យរាងខៀវស្រាលបន្តិច

  final List<SubjectRecord> subjects = const [
    SubjectRecord(
      subjectName: 'ការអភិវឌ្ឍកម្មវិធីទូរស័ព្ទ (Flutter)',
      teacher: 'ណែណាមស្ម័គ្រ',
      group: 'GIC-S8-B',
      sessions: [
        SessionRecord(name: 'វេនទី ១', checkIn: '07:30 AM', checkOut: '09:45 AM', status: 'present'),
        SessionRecord(name: 'វេនទី ២', checkIn: '10:00 AM', checkOut: '11:30 AM', status: 'present'),
      ],
    ),
  ];

  final List<StudentAttendance> students = const [
    StudentAttendance(name: 'វ៉ែត វិស្វករជំនួយ', section: 'ផ្នែក A', group: 'G-1', status: 'present'),
    StudentAttendance(name: 'សុខ ដារា', section: 'ផ្នែក A', group: 'G-2', status: 'late'),
    StudentAttendance(name: 'ចាន់ ស្រីពេជ្រ', section: 'ផ្នែក B', group: 'G-1', status: 'permission'),
    StudentAttendance(name: 'លី ម៉េងហុង', section: 'ផ្នែក B', group: 'G-3', status: 'absent'),
  ];

  void _showStudentListSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        builder: (_, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('បញ្ជីឈ្មោះនិស្សិត', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: students.length,
                  itemBuilder: (_, i) => _buildStudentRow(students[i]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        title: InkWell(
          onTap: _showStudentListSheet,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('ថ្នាក់ វិស្វករជំនាញ', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.unfold_more_rounded, color: Colors.white70, size: 18),
              ],
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('ស្ថានភាពវត្តមានប្រចាំថ្ងៃ', style: TextStyle(fontSize: 12, color: Colors.white70, letterSpacing: 0.5)),
                SizedBox(height: 5),
                Text('ថ្ងៃព្រហស្បតិ៍ ទី០១ តុលា ២០២៤', style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            _buildStatsRow(),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('វត្តមានរបស់អ្នក', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                TextButton.icon(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AttendanceReportScreen())),
                  icon: const Icon(Icons.description_outlined, size: 18),
                  label: const Text('របាយការណ៍', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  style: TextButton.styleFrom(
                    foregroundColor: primaryColor,
                    backgroundColor: primaryColor.withOpacity(0.08),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                )
              ],
            ),
            const SizedBox(height: 14),
            ...subjects.map((subject) => _SubjectCard(subject: subject, roleColor: primaryColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _StatCard(label: 'វត្តមាន', value: 20, color: const Color(0xFF10B981)),
        const SizedBox(width: 10),
        _StatCard(label: 'អវត្តមាន', value: 1, color: const Color(0xFFEF4444)),
        const SizedBox(width: 10),
        _StatCard(label: 'យឺត', value: 1, color: const Color(0xFFF59E0B)),
        const SizedBox(width: 10),
        _StatCard(label: 'ច្បាប់', value: 2, color: const Color(0xFF3B82F6)),
      ],
    );
  }

  Widget _buildStudentRow(StudentAttendance student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: primaryColor.withOpacity(0.1),
            child: Text(student.name[0], style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF334155))),
                const SizedBox(height: 2),
                Text('${student.section} • ${student.group}', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
              ],
            ),
          ),
          _StatusBadge(status: student.status),
        ],
      ),
    );
  }
}

// --- Supporting Widgets ---

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          children: [
            Text(value.toString().padLeft(2, '0'), style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black45)),
          ],
        ),
      ),
    );
  }
}

class _SubjectCard extends StatelessWidget {
  final SubjectRecord subject;
  final Color roleColor;

  const _SubjectCard({required this.subject, required this.roleColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          iconColor: roleColor,
          collapsedIconColor: Colors.grey,
          title: Text(subject.subjectName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text('គ្រូ: ${subject.teacher}  |  ${subject.group}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: subject.sessions.map((s) => _buildSessionRow(s)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionRow(SessionRecord session) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(session.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF334155))),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.schedule_rounded, size: 14, color: Colors.black38),
                  const SizedBox(width: 5),
                  Text('${session.checkIn} - ${session.checkOut}', style: const TextStyle(fontSize: 11, color: Colors.black54)),
                ],
              ),
            ],
          ),
          _StatusBadge(status: session.status),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    String text;
    switch (status) {
      case 'present': color = const Color(0xFF10B981); text = 'វត្តមាន'; break;
      case 'late': color = const Color(0xFFF59E0B); text = 'យឺត'; break;
      case 'absent': color = const Color(0xFFEF4444); text = 'អវត្តមាន'; break;
      default: color = const Color(0xFF3B82F6); text = 'ច្បាប់';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}