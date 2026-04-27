import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  String selectedDate = '01';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Class Schedule',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildCalendarStrip(),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildShiftDropdown(),
                const SizedBox(height: 20),

                _buildSectionHeader('Civil Engineering'),
                _buildScheduleCard(
                  '08:00 AM',
                  '09:30 AM',
                  'Structural Analysis',
                  'Room 401, 402 • Morning',
                ),
                _buildScheduleCard(
                  '09:45 AM',
                  '11:15 AM',
                  'Structural Analysis',
                  'Room 401, 402 • Morning',
                ),

                const SizedBox(height: 20),
                _buildSectionHeader('Accounting'),
                _buildScheduleCard(
                  '02:00 PM',
                  '03:30 PM',
                  'Financial Accounting',
                  'Room 501 • Afternoon',
                ),
                _buildScheduleCard(
                  '03:45 PM',
                  '05:15 PM',
                  'Financial Accounting',
                  'Room 501 • Afternoon',
                ),

                const SizedBox(height: 20),
                _buildSectionHeader('Weekend'),
                _buildScheduleCard(
                  '08:00 AM',
                  '09:30 PM',
                  'Mobile App',
                  'Room 501 • Morning',
                ),
                _buildScheduleCard(
                  '09:45 AM',
                  '011:30 AM',
                  'Mobile App',
                  'Room 501 • Morning',
                ),
                _buildScheduleCard(
                  '01:30 PM',
                  '03:30 PM',
                  'Mobile App',
                  'Room 501 • Afternoon',
                ),
                _buildScheduleCard(
                  '03:45 PM',
                  '05:15 PM',
                  'Mobile App',
                  'Room 501 • Afternoon',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarStrip() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          _dateItem('S', '30', false),
          _dateItem('M', '01', true),
          _dateItem('T', '02', false),
          _dateItem('W', '03', false),
          _dateItem('T', '04', false),
          _dateItem('F', '05', false),
          _dateItem('S', '06', false),
        ],
      ),
    );
  }

  Widget _dateItem(String day, String date, bool isSelected) {
    bool active = selectedDate == date;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDate = date;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: active
              ? [BoxShadow(color: Colors.black12, blurRadius: 4)]
              : [],
        ),
        child: Column(
          children: [
            Text(
              day,
              style: TextStyle(
                color: active ? Colors.white70 : Colors.green,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              date,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: active ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShiftDropdown() {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const Icon(Icons.access_time_filled, color: Colors.green),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Choose Shift',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          fontSize: 13,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildScheduleCard(
    String start,
    String end,
    String subject,
    String info,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      start,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      end,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(width: 15),

                Container(height: 40, width: 1, color: Colors.green),
                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subject,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 14,
                            color: Colors.green,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            info,
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
