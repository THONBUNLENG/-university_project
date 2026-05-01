import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:school_app/constants/app_color.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'attendance_save.dart';

enum AttendanceStatus { present, absent, late, permission, none }

class Student {
  final String id;
  final String name;
  final String imageUrl;
  AttendanceStatus status;

  Student({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.status = AttendanceStatus.none,
  });
}

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  int _selectedTab = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<Student> section1 = [
    Student(
      id: '0A51288',
      name: 'Vong Fanong (F)',
      status: AttendanceStatus.present,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxUyIuNpx0KWDlSFbD18TlBAF99B5ORMjxKg&s',
    ),
    Student(
      id: '0A51288',
      name: 'Chi Mana (F)',
      status: AttendanceStatus.absent,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVub9Lgu9KYdNerCQsoEukNywfP-bP7hD_7g&s',
    ),
    Student(
      id: '0A51288',
      name: 'Prime Yuna (F)',
      status: AttendanceStatus.present,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcScMFMzRxrL23H6a_X7mmMwCC-vHiz3_RuHZQ&s',
    ),
    Student(
      id: '0A51288',
      name: 'Mony Gechly (F)',
      status: AttendanceStatus.present,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZccpLcCUqQxpd_RfwKmBd9PLjY7Iu--9QzQ&s',
    ),
    Student(
      id: '0A51289',
      name: 'Dara Kosal (M)',
      status: AttendanceStatus.late,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQP1H6QeRJQbqUiL001DcOLil1gw42mFAvY3w&s',
    ),
    Student(
      id: '0A51290',
      name: 'Sreyla Chan (F)',
      status: AttendanceStatus.permission,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-i9vAIR-jpKy01oZrXIvKvm3aDVucap-u8A&s',
    ),
  ];

  final List<Student> section2 = [
    Student(
      id: '0B10011',
      name: 'Panha Rith (M)',
      status: AttendanceStatus.present,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGL7auymuKqvjNlPZEPKq05NcIjmN4ERlXyA&s',
    ),
    Student(
      id: '0B10012',
      name: 'Bopha Lim (F)',
      status: AttendanceStatus.absent,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRwK1GQilKICNurHaQLv25wEc-wBiCNzxZk3Q&s',
    ),
    Student(
      id: '0B10013',
      name: 'Visal Keo (M)',
      status: AttendanceStatus.none,
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFaSAsTM9ZaxrVdVHv1BEgfbQTdUe-lTCK8A&s',
    ),
  ];

  List<Student> get currentSection => _selectedTab == 0 ? section1 : section2;

  List<Student> get filteredStudents {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) return currentSection;
    return currentSection
        .where(
          (s) => s.name.toLowerCase().contains(query) || s.id.contains(query),
        )
        .toList();
  }

  int get presentCount => [
    ...section1,
    ...section2,
  ].where((s) => s.status == AttendanceStatus.present).length;

  int get absentCount => [
    ...section1,
    ...section2,
  ].where((s) => s.status == AttendanceStatus.absent).length;

  int get lateCount => [
    ...section1,
    ...section2,
  ].where((s) => s.status == AttendanceStatus.late).length;

  int get permissionCount => [
    ...section1,
    ...section2,
  ].where((s) => s.status == AttendanceStatus.permission).length;

  void _goToTakeAttendance() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            TakeAttendanceScreen(section1: section1, section2: section2),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: AppColor.backgroundColor,
        leading: const BackButton(color: Colors.white),
        title: TextWidget(
          'Software Engineering',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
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
                      children: [
                        TextWidget(
                          'Morning',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF888888),
                          ),
                        ),
                        TextWidget(
                          'Friday, 17 October 2025',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _goToTakeAttendance,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: const Color(0xFF2E9E8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        elevation: 0,
                      ),
                      child: TextWidget(
                        'Be present',
                        color: AppColor.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _statCard(
                        label: 'Present',
                        value: presentCount,
                        bgColor: const Color(0xFFE6F7F2),
                        contentColor: Colors.green,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _statCard(
                        label: 'Absent',
                        value: absentCount,
                        bgColor: const Color(0xFFFEF0EE),
                        contentColor: const Color(0xFFE53935),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _statCard(
                        label: 'Late',
                        value: lateCount,
                        bgColor: const Color(0xFFFFF8E6),
                        contentColor: const Color(0xFFFFA000),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _statCard(
                        label: 'Permission',
                        value: permissionCount,
                        bgColor: const Color(0xFFEEF3FF),
                        contentColor: const Color(0xFF3949AB),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFE0E0E0),
                      width: 0.5,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Search Student ID or Student Name',
                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Color(0xFFAAAAAA),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColor.backgroundColor,
                        size: 20,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _TabItem(
                      label: 'Section 1',
                      isActive: _selectedTab == 0,
                      onTap: () => setState(() => _selectedTab = 0),
                    ),
                    const SizedBox(width: 24),
                    _TabItem(
                      label: 'Section 2',
                      isActive: _selectedTab == 1,
                      onTap: () => setState(() => _selectedTab = 1),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredStudents.isEmpty
                ? Center(
                    child: TextWidget(
                      'No students found',
                      color: Color(0xFF888888),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemCount: filteredStudents.length,
                    itemBuilder: (_, i) => _StudentCard(
                      student: filteredStudents[i],
                      readOnly: true,
                      onStatusChanged: (_) {},
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

Widget _statCard({
  required String label,
  required int value,
  required Color bgColor,
  required Color contentColor,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      children: [
        TextWidget(
          value.toString(),
          color: contentColor,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        const SizedBox(height: 4),
        TextWidget(
          label,
          color: contentColor.withValues(alpha: 0.8),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ],
    ),
  );
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          TextWidget(
            label,
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
            color: isActive ? const Color(0xFF2E9E8A) : const Color(0xFF888888),
          ),
          const SizedBox(height: 6),
          if (isActive)
            Container(
              height: 2,
              width: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF2E9E8A),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
        ],
      ),
    );
  }
}

class _StudentCard extends StatefulWidget {
  final void Function(AttendanceStatus)? onStatusChanged;
  final Student student;
  final bool readOnly;

  const _StudentCard({
    required this.student,
    required this.readOnly,
    required this.onStatusChanged,
  });

  @override
  State<_StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<_StudentCard> {
  void _setStatus(AttendanceStatus status) {
    if (widget.readOnly) return;
    setState(() => widget.student.status = status);
    widget.onStatusChanged?.call(status);
  }

  Widget _studentImage() {
    if (widget.student.imageUrl.isEmpty) {
      return _fallbackAvatar();
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: widget.student.imageUrl,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        placeholder: (_, _) => Container(
          width: 56,
          height: 56,
          color: const Color(0xFFE0E0E0),
          child: const Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
        errorWidget: (_, _, _) => _fallbackAvatar(),
      ),
    );
  }

  Widget _fallbackAvatar() {
    return CircleAvatar(
      radius: 28,
      backgroundColor: const Color(0xFFE0E0E0),
      child: TextWidget(
        widget.student.name.isNotEmpty
            ? widget.student.name.substring(0, 1).toUpperCase()
            : '?',
        fontSize: 22,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _studentImage(),
          const SizedBox(height: 8),
          TextWidget(
            widget.student.name,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF1A1A1A),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          TextWidget(
            'ID : ${widget.student.id}',
            fontSize: 10,
            color: const Color(0xFF999999),
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
            childAspectRatio: 2.4,
            children: [
              _AttBtn(
                label: 'Presence',
                status: AttendanceStatus.present,
                current: widget.student.status,
                activeColor: Colors.green,
                onTap: () => _setStatus(AttendanceStatus.present),
              ),
              _AttBtn(
                label: 'Absent',
                status: AttendanceStatus.absent,
                current: widget.student.status,
                activeColor: const Color(0xFFF87171),
                onTap: () => _setStatus(AttendanceStatus.absent),
              ),
              _AttBtn(
                label: 'Late',
                status: AttendanceStatus.late,
                current: widget.student.status,
                activeColor: const Color(0xFFFBBF24),
                onTap: () => _setStatus(AttendanceStatus.late),
              ),
              _AttBtn(
                label: 'Permission',
                status: AttendanceStatus.permission,
                current: widget.student.status,
                activeColor: const Color(0xFF818CF8),
                onTap: () => _setStatus(AttendanceStatus.permission),
              ),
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

  const _AttBtn({
    required this.label,
    required this.status,
    required this.current,
    required this.activeColor,
    required this.onTap,
  });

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
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.white : const Color(0xFF888888),
          ),
        ),
      ),
    );
  }
}
