import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'attendance_save.dart';

// ============================================================
// DATA MODEL
// ============================================================

enum AttendanceStatus { present, absent, late, permission, none }

class Student {
  final String id;
  final String name;
  AttendanceStatus status;

  Student({required this.id, required this.name, this.status = AttendanceStatus.none});
}

// ============================================================
// SCREEN 1 — Attendance List (View Mode)
// ============================================================

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  int _selectedTab = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<Student> section1 = [
    Student(id: '0A51288', name: 'Vong Fanong (F)', status: AttendanceStatus.present),
    Student(id: '0A51288', name: 'Chi Mana (F)', status: AttendanceStatus.absent),
    Student(id: '0A51288', name: 'Prime Yuna (F)', status: AttendanceStatus.present),
    Student(id: '0A51288', name: 'Mony Gechly (F)', status: AttendanceStatus.present),
    Student(id: '0A51289', name: 'Dara Kosal (M)', status: AttendanceStatus.late),
    Student(id: '0A51290', name: 'Sreyla Chan (F)', status: AttendanceStatus.permission),
  ];

  final List<Student> section2 = [
    Student(id: '0B10011', name: 'Panha Rith (M)', status: AttendanceStatus.present),
    Student(id: '0B10012', name: 'Bopha Lim (F)', status: AttendanceStatus.absent),
    Student(id: '0B10013', name: 'Visal Keo (M)', status: AttendanceStatus.none),
  ];
  final List<Student> section3 = [
    Student(id: '0B10011', name: 'Panha Rith (M)', status: AttendanceStatus.present),
    Student(id: '0B10012', name: 'Bopha Lim (F)', status: AttendanceStatus.absent),
    Student(id: '0B10013', name: 'Visal Keo (M)', status: AttendanceStatus.none),
    Student(id: '0A51289', name: 'Dara Kosal (M)', status: AttendanceStatus.late),
    Student(id: '0A51290', name: 'Sreyla Chan (F)', status: AttendanceStatus.permission),
  ];

  List<Student> get currentSection => _selectedTab == 0 ? section1 : section2;

  List<Student> get filteredStudents {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) return currentSection;
    return currentSection
        .where((s) => s.name.toLowerCase().contains(query) || s.id.contains(query))
        .toList();
  }

  int get presentCount => [...section1, ...section2].where((s) => s.status == AttendanceStatus.present).length;
  int get absentCount => [...section1, ...section2].where((s) => s.status == AttendanceStatus.absent).length;
  int get lateCount => [...section1, ...section2].where((s) => s.status == AttendanceStatus.late).length;
  int get permissionCount => [...section1, ...section2].where((s) => s.status == AttendanceStatus.permission).length;

  void _goToTakeAttendance() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TakeAttendanceScreen(
          section1: section1,
          section2: section2,
          section3: section3,
        ),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        backgroundColor: Colors.green,
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text(
          'Software Engineering',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        TextWidget('Morning', style: TextStyle(fontSize: 12, color: Color(0xFF888888))),
                        TextWidget('Friday, 17 October 2025',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _goToTakeAttendance,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF2E9E8A),
                        side: const BorderSide(color: Color(0xFF2E9E8A), width: 1.5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        elevation: 0,
                      ),
                      child: TextWidget('យកវត្តមាន', style: TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _StatCard(label: 'Present', value: presentCount, color: const Color(0xFFE6F7F2)),
                    const SizedBox(width: 8),
                    _StatCard(label: 'Absent', value: absentCount, color: const Color(0xFFFEF0EE)),
                    const SizedBox(width: 8),
                    _StatCard(label: 'Late', value: lateCount, color: const Color(0xFFFFF8E6)),
                    const SizedBox(width: 8),
                    _StatCard(label: 'Permission', value: permissionCount, color: const Color(0xFFEEF3FF)),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Search Student ID or Student Name',
                      hintStyle: TextStyle(fontSize: 13, color: Color(0xFFAAAAAA)),
                      prefixIcon: Icon(Icons.search, color: Color(0xFFAAAAAA), size: 20),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _TabItem(label: 'Section 1', isActive: _selectedTab == 0, onTap: () => setState(() => _selectedTab = 0)),
                    const SizedBox(width: 24),
                    _TabItem(label: 'Section 2', isActive: _selectedTab == 1, onTap: () => setState(() => _selectedTab = 1)),
                    const SizedBox(width: 24,),
                    _TabItem(label: 'Section 3', isActive: _selectedTab == 2, onTap: () => setState(() => _selectedTab = 2)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredStudents.isEmpty
                ? const Center(child: Text('No students found', style: TextStyle(color: Color(0xFF888888))))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: filteredStudents.length,
                    itemBuilder: (_, i) => _StudentCard(student: filteredStudents[i], readOnly: true),
                  ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// SHARED WIDGETS (used by both files)
// ============================================================

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Text(value.toString().padLeft(2, '0'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF888888))),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabItem({required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
                color: isActive ? const Color(0xFF2E9E8A) : const Color(0xFF888888),
              )),
          const SizedBox(height: 6),
          if (isActive)
            Container(
              height: 2,
              width: 60,
              decoration: BoxDecoration(color: const Color(0xFF2E9E8A), borderRadius: BorderRadius.circular(2)),
            ),
        ],
      ),
    );
  }
}

class _StudentCard extends StatefulWidget {
  final Student student;
  final bool readOnly;
  final void Function(AttendanceStatus)? onStatusChanged;

  const _StudentCard({required this.student, required this.readOnly, this.onStatusChanged});

  @override
  State<_StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<_StudentCard> {
  void _setStatus(AttendanceStatus status) {
    if (widget.readOnly) return;
    setState(() => widget.student.status = status);
    widget.onStatusChanged?.call(status);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: const Color(0xFFE0E0E0),
            child: Text(widget.student.name.substring(0, 1),
                style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 8),
          Text(widget.student.name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF1A1A1A)),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          Text('ID : ${widget.student.id}', style: const TextStyle(fontSize: 10, color: Color(0xFF999999))),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 2.4,
            children: [
              _AttBtn(label: 'វត្តមាន', status: AttendanceStatus.present, current: widget.student.status, activeColor: const Color(0xFF2E9E8A), onTap: () => _setStatus(AttendanceStatus.present)),
              _AttBtn(label: 'អវត្តមាន', status: AttendanceStatus.absent, current: widget.student.status, activeColor: const Color(0xFFF87171), onTap: () => _setStatus(AttendanceStatus.absent)),
              _AttBtn(label: 'យឺត', status: AttendanceStatus.late, current: widget.student.status, activeColor: const Color(0xFFFBBF24), onTap: () => _setStatus(AttendanceStatus.late)),
              _AttBtn(label: 'សុំច្បាប់', status: AttendanceStatus.permission, current: widget.student.status, activeColor: const Color(0xFF818CF8), onTap: () => _setStatus(AttendanceStatus.permission)),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttBtn extends StatelessWidget {
  final String label;
  final AttendanceStatus status;
  final AttendanceStatus current;
  final Color activeColor;
  final VoidCallback onTap;

  const _AttBtn({required this.label, required this.status, required this.current, required this.activeColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isActive = current == status;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? activeColor : const Color(0xFFF0F0F0),
          borderRadius: BorderRadius.circular(7),
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: isActive ? Colors.white : const Color(0xFF888888),
            )),
      ),
    );
  }
}
