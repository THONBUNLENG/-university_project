import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../../../constants/app_color.dart';
import 'attendance_fb.dart';

class AttendanceFbSaveScreen extends StatefulWidget {
  final List<Student> section1;
  final List<Student> section2;

  const AttendanceFbSaveScreen({
    super.key,
    required this.section1,
    required this.section2,
  });

  @override
  State<AttendanceFbSaveScreen> createState() => _AttendanceFbSaveScreenState();
}

class _AttendanceFbSaveScreenState extends State<AttendanceFbSaveScreen> {
  int _selectedTab = 0;
  final TextEditingController _searchController = TextEditingController();

  List<Student> get currentSection =>
      _selectedTab == 0 ? widget.section1 : widget.section2;

  List<Student> get filteredStudents {
    final query = _searchController.text.toLowerCase();

    if (query.isEmpty) return currentSection;

    return currentSection.where((s) {
      return s.name.toLowerCase().contains(query) ||
          s.id.toLowerCase().contains(query);
    }).toList();
  }

  List<Student> get allStudents => [...widget.section1, ...widget.section2];

  int get presentCount =>
      allStudents.where((s) => s.status == AttendanceFbStatus.present).length;

  int get absentCount =>
      allStudents.where((s) => s.status == AttendanceFbStatus.absent).length;

  int get lateCount =>
      allStudents.where((s) => s.status == AttendanceFbStatus.late).length;

  int get permissionCount => allStudents
      .where((s) => s.status == AttendanceFbStatus.permission)
      .length;

  void _onSave() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => SaveConfirmDialog(
        onConfirm: () {
          Navigator.pop(context);
          Navigator.pop(context);
        },
        onCancel: () => Navigator.pop(context),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: AppColor.backgroundColor,
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
        title: TextWidget(
          'Finances and Backing',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _topInfo(),
                const SizedBox(height: 14),
                _summaryCards(),
                const SizedBox(height: 14),
                _searchBox(),
                const SizedBox(height: 14),
                _sectionTabs(),
              ],
            ),
          ),
          Expanded(
            child: filteredStudents.isEmpty
                ? Center(
                    child: TextWidget(
                      'No students found',
                      color: const Color(0xFF888888),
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
                      readOnly: false,
                      onStatusChanged: (_) => setState(() {}),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _topInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget('Morning', fontSize: 12, color: const Color(0xFF888888)),
            TextWidget(
              'Friday, 17 October 2025',
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        ElevatedButton(
          onPressed: _onSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 0,
          ),
          child: TextWidget('Save', color: Colors.white, fontSize: 14),
        ),
      ],
    );
  }

  Widget _summaryCards() {
    return Row(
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
    );
  }

  Widget _searchBox() {
    return Container(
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
          hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
          prefixIcon: Icon(
            Icons.search,
            color: AppColor.backgroundColor,
            size: 20,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }

  Widget _sectionTabs() {
    return Row(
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
    );
  }
}

class SaveConfirmDialog extends StatelessWidget {
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const SaveConfirmDialog({
    super.key,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF2E9E8A), width: 2),
              ),
              child: const Icon(
                Icons.info_outline,
                color: Color(0xFF2E9E8A),
                size: 28,
              ),
            ),
            const SizedBox(height: 14),
            TextWidget(
              'Save',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
            const SizedBox(height: 8),
            TextWidget(
              'Would you like to provide more information?',
              textAlign: TextAlign.center,
              fontSize: 13,
              color: const Color(0xFF888888),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFF0F0F0),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: TextWidget(
                      'Cancel',
                      color: const Color(0xFF555555),
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                    ),
                    child: TextWidget(
                      'Yes',
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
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
  final Student student;
  final bool readOnly;
  final void Function(AttendanceFbStatus)? onStatusChanged;

  const _StudentCard({
    required this.student,
    required this.readOnly,
    this.onStatusChanged,
  });

  @override
  State<_StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<_StudentCard> {
  void _setStatus(AttendanceFbStatus status) {
    if (widget.readOnly) return;

    setState(() {
      widget.student.status = status;
    });

    widget.onStatusChanged?.call(status);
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
                status: AttendanceFbStatus.present,
                current: widget.student.status,
                activeColor: Colors.green,
                onTap: () => _setStatus(AttendanceFbStatus.present),
              ),
              _AttBtn(
                label: 'Absent',
                status: AttendanceFbStatus.absent,
                current: widget.student.status,
                activeColor: const Color(0xFFF87171),
                onTap: () => _setStatus(AttendanceFbStatus.absent),
              ),
              _AttBtn(
                label: 'Late',
                status: AttendanceFbStatus.late,
                current: widget.student.status,
                activeColor: const Color(0xFFFBBF24),
                onTap: () => _setStatus(AttendanceFbStatus.late),
              ),
              _AttBtn(
                label: 'Permission',
                status: AttendanceFbStatus.permission,
                current: widget.student.status,
                activeColor: const Color(0xFF818CF8),
                onTap: () => _setStatus(AttendanceFbStatus.permission),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _studentImage() {
    final imageUrl = widget.student.imageUrl;

    if (imageUrl.isEmpty) {
      return _fallbackAvatar();
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        placeholder: (_, __) => Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          color: const Color(0xFFE0E0E0),
          child: const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        errorWidget: (_, __, ___) => _fallbackAvatar(),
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
}

class _AttBtn extends StatelessWidget {
  final String label;
  final AttendanceFbStatus status;
  final AttendanceFbStatus current;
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
        child: TextWidget(
          label,
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: isActive ? Colors.white : const Color(0xFF888888),
        ),
      ),
    );
  }
}
