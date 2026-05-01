import 'package:flutter/material.dart';
import '../../../../../constants/string_extension.dart';
import 'leave_request_profile.dart';

class BrandGradient {
  static const luxury = LinearGradient(
    colors: [Color(0xFF00737E), Color(0xFF008996)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class LeaveRequestScreen extends StatefulWidget {
  const LeaveRequestScreen({super.key});

  @override
  State<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  String selectedFilter = 'All';
  DateTime? selectedDate;
  String searchQuery = '';

  List<Map<String, String>> get filteredLeaves {
    return leaveRequests.where((leave) {
      final matchesStatus =
          selectedFilter == 'All' || leave['status'] == selectedFilter;
      final matchesSearch = leave['name']!.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      if (selectedDate == null) return matchesStatus && matchesSearch;

      try {
        final leaveDates = leave['date']!.split(' - ');
        DateTime startDate = _parseDate(leaveDates[0]);
        DateTime endDate = leaveDates.length == 2
            ? _parseDate(leaveDates[1])
            : startDate;

        final compareDate = DateTime(
          selectedDate!.year,
          selectedDate!.month,
          selectedDate!.day,
        );
        final sDate = DateTime(startDate.year, startDate.month, startDate.day);
        final eDate = DateTime(endDate.year, endDate.month, endDate.day);

        final matchesDate =
            (compareDate.isAtSameMomentAs(sDate) ||
                compareDate.isAtSameMomentAs(eDate)) ||
            (compareDate.isAfter(sDate) && compareDate.isBefore(eDate));

        return matchesStatus && matchesSearch && matchesDate;
      } catch (e) {
        return matchesStatus && matchesSearch;
      }
    }).toList();
  }

  DateTime _parseDate(String date) {
    try {
      final parts = date.trim().split('/');
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[0]),
        int.parse(parts[1]),
      );
    } catch (e) {
      return DateTime.now();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color tealTheme = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);
    final Color surfaceColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color mainTextColor = isDark ? Colors.white : Colors.black;
    final Color labelTextColor = isDark ? Colors.white60 : Colors.grey.shade700;
    final Color dividerColor = isDark
        ? Colors.white12
        : const Color(0xFFEEEEEE);

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [tealTheme, tealTheme.withValues(alpha: 0.8)],
            ),
          ),
        ),
        title: Text(
          'leave_requests'.tr,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              style: TextStyle(color: mainTextColor),
              decoration: InputDecoration(
                filled: true,
                fillColor: surfaceColor,
                hintText: 'search_by_name'.tr,
                hintStyle: TextStyle(color: labelTextColor),
                prefixIcon: Icon(Icons.search, color: tealTheme),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: dividerColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: dividerColor),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildFilterChip(
                    context,
                    selectedDate != null
                        ? "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}"
                        : "date_any".tr,
                    Icons.calendar_today,
                    tealTheme,
                    surfaceColor,
                    dividerColor,
                    mainTextColor,
                    onTap: () => _selectDate(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterChip(
                    context,
                    selectedFilter.tr,
                    Icons.border_all_outlined,
                    tealTheme,
                    surfaceColor,
                    dividerColor,
                    mainTextColor,
                    onTap: () => _selectStatus(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: filteredLeaves.isEmpty
                ? Center(
                    child: Text(
                      'no_requests_found'.tr,
                      style: TextStyle(color: labelTextColor),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredLeaves.length,
                    itemBuilder: (context, index) {
                      final leave = filteredLeaves[index];
                      return LeaveCard(
                        name: leave['name']!,
                        type: leave['type']!,
                        date: leave['date']!,
                        status: leave['status']!,
                        avatarUrl: leave['avatarUrl']!,
                        surfaceColor: surfaceColor,
                        mainTextColor: mainTextColor,
                        labelTextColor: labelTextColor,
                        dividerColor: dividerColor,
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: tealTheme,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LeaveRequestForm()),
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    IconData icon,
    Color teal,
    Color surface,
    Color divider,
    Color text, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: divider),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: teal, size: 16),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  color: text,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  final List<Map<String, String>> leaveRequests = [
    {
      'name': 'Ethan Harper',
      'type': 'Sick Leave',
      'date': '03/15/2025 - 03/17/2025',
      'status': 'Pending',
      'avatarUrl': 'https://i.pravatar.cc/150?u=ethan',
    },
    {
      'name': 'Sophia Bennett',
      'type': 'Vacation',
      'date': '04/20/2025 - 04/25/2025',
      'status': 'Approved',
      'avatarUrl': 'https://i.pravatar.cc/150?u=sophia',
    },
    {
      'name': 'Liam Carter',
      'type': 'Emergency Leave',
      'date': '05/05/2025 - 05/06/2025',
      'status': 'Denied',
      'avatarUrl': 'https://i.pravatar.cc/150?u=liam',
    },
  ];

  void _selectStatus(BuildContext context) {
    final statuses = ['All', 'Pending', 'Approved', 'Denied'];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: statuses
            .map(
              (s) => ListTile(
                title: Text(s.tr),
                onTap: () {
                  setState(() => selectedFilter = s);
                  Navigator.pop(context);
                },
              ),
            )
            .toList(),
      ),
    );
  }
}

class LeaveCard extends StatelessWidget {
  final String name, type, date, status, avatarUrl;
  final Color surfaceColor, mainTextColor, labelTextColor, dividerColor;

  const LeaveCard({
    super.key,
    required this.name,
    required this.type,
    required this.date,
    required this.status,
    required this.avatarUrl,
    required this.surfaceColor,
    required this.mainTextColor,
    required this.labelTextColor,
    required this.dividerColor,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (status) {
      case 'Approved':
        statusColor = Colors.green;
        break;
      case 'Denied':
        statusColor = Colors.red;
        break;
      case 'Pending':
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.teal;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 28, backgroundImage: NetworkImage(avatarUrl)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: mainTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${type.tr} · $date',
                  style: TextStyle(fontSize: 12, color: labelTextColor),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status.tr,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
