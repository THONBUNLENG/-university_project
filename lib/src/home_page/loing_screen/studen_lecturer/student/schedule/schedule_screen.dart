import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDay = DateTime.now().weekday - 1; // 0=Mon

  final List<String> _days = ['ច', 'អ', 'ព', 'ព្រ', 'ស', 'ស្អ'];
  final List<String> _daysFull = ['ចន្ទ', 'អង្គារ', 'ពុធ', 'ព្រហស្បតិ៍', 'សុក្រ', 'សៅរ៍'];

  final Map<int, List<Map<String, String>>> _schedule = {
    0: [
      {'subject': 'ភាសាសរសេរកម្មវិធី', 'time': '07:00 - 09:30', 'room': ' បន្ទប់ 101', 'teacher': 'លោក ត្រូន លីមហ័ន'},
      {'subject': 'គណិតវិទ្យា', 'time': '09:45 - 11:15', 'room': 'បន្ទប់ 202', 'teacher': 'លោក ចាន់ ដារា'},
    ],
    1: [
      {'subject': 'ការគ្រប់គ្រងប្រព័ន្ធ', 'time': '07:00 - 09:30', 'room': 'បន្ទប់ 103', 'teacher': 'លោក ជោស ប្លរ'},
    ],
    2: [
      {'subject': 'ភាសាអង់គ្លេស', 'time': '07:00 - 09:30', 'room': 'បន្ទប់ 305', 'teacher': 'លោកស្រី គង់ ស្រីរ័ត្ន'},
      {'subject': 'ការគ្រប់គ្រម', 'time': '09:45 - 11:15', 'room': 'បន្ទប់ 201', 'teacher': 'លោក ០ប ជង'},
      {'subject': 'Project Work', 'time': '13:00 - 15:00', 'room': 'LabIT', 'teacher': 'លោក វ៉ែត វិស្វករ'},
    ],
    3: [
      {'subject': 'ភាសាសរសេរកម្មវិធី', 'time': '07:00 - 09:30', 'room': 'បន្ទប់ 101', 'teacher': 'លោក ត្រូន លីមហ័ន'},
    ],
    4: [
      {'subject': 'ការស្រាវជ្រាវ', 'time': '07:00 - 09:30', 'room': 'បន្ទប់ 102', 'teacher': 'លោក ។ ជំ'},
      {'subject': 'គណិតវិទ្យា', 'time': '09:45 - 11:15', 'room': 'បន្ទប់ 202', 'teacher': 'លោក ចាន់ ដារា'},
    ],
    5: [],
  };

  List<Map<String, String>> get _todaySchedule => _schedule[_selectedDay] ?? [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('កាលវិភាគ', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      body: Column(
        children: [
          // Day selector
          Container(
            color: const Color(0xFF1E7A6E),
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Row(
              children: List.generate(_days.length, (i) {
                final isSelected = _selectedDay == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedDay = i),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: isSelected ? Colors.transparent : Colors.white38, width: 0.5),
                      ),
                      child: Text(_days[i], textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: isSelected ? const Color(0xFF1E7A6E) : Colors.white)),
                    ),
                  ),
                );
              }),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                Text(_daysFull[_selectedDay], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                const SizedBox(height: 12),
                if (_todaySchedule.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Column(children: [
                        Icon(Icons.event_available, size: 48, color: Colors.grey[300]),
                        const SizedBox(height: 10),
                        Text('គ្មានថ្នាក់', style: TextStyle(color: Colors.grey[400], fontSize: 14)),
                      ]),
                    ),
                  )
                else
                  ..._todaySchedule.map((s) => _ScheduleCard(schedule: s)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final Map<String, String> schedule;
  const _ScheduleCard({required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            width: 4, height: 60,
            decoration: BoxDecoration(color: const Color(0xFF1E7A6E), borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(schedule['subject']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.access_time, size: 12, color: Color(0xFF888888)),
                  const SizedBox(width: 4),
                  Text(schedule['time']!, style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                ]),
                const SizedBox(height: 3),
                Row(children: [
                  const Icon(Icons.room, size: 12, color: Color(0xFF888888)),
                  const SizedBox(width: 4),
                  Text(schedule['room']!, style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                  const SizedBox(width: 10),
                  const Icon(Icons.person, size: 12, color: Color(0xFF888888)),
                  const SizedBox(width: 4),
                  Expanded(child: Text(schedule['teacher']!, style: const TextStyle(fontSize: 11, color: Color(0xFF888888)), overflow: TextOverflow.ellipsis)),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}