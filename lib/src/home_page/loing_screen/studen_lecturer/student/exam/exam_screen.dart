import 'package:flutter/material.dart';

class ExamScreen extends StatefulWidget {
  const ExamScreen({super.key});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> upcomingExams = [
    {'subject': 'ភាសាសរសេរកម្មវិធីជំជំ ២', 'date': '15-11-2024', 'time': '07:30 AM', 'room': 'ห้อง 101', 'duration': '2 ម៉ោង', 'type': 'midterm'},
    {'subject': 'ការគ្រប់គ្រងប្រព័ន្ធព័ត៌មាន', 'date': '18-11-2024', 'time': '09:45 AM', 'room': 'ห้อง 202', 'duration': '1.5 ម៉ោង', 'type': 'final'},
    {'subject': 'គណិតវិទ្យា', 'date': '20-11-2024', 'time': '07:30 AM', 'room': 'ห้อง 305', 'duration': '2 ម៉ោង', 'type': 'midterm'},
  ];

  final List<Map<String, dynamic>> pastExams = [
    {'subject': 'ភាសាអង់គ្លេស', 'date': '10-10-2024', 'score': 85, 'total': 100, 'grade': 'A'},
    {'subject': 'ការស្រាវជ្រាវ', 'date': '08-10-2024', 'score': 72, 'total': 100, 'grade': 'B'},
    {'subject': 'ភាសាសរសេរកម្មវិធី ១', 'date': '05-10-2024', 'score': 91, 'total': 100, 'grade': 'A+'},
  ];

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
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('កាលវិភាគប្រឡង', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          tabs: const [Tab(text: 'ប្រឡងខ្ចប'), Tab(text: 'ប្រឡងហើយ')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Upcoming
          ListView(
            padding: const EdgeInsets.all(14),
            children: upcomingExams.map((e) => _ExamCard(exam: e)).toList(),
          ),
          // Past
          ListView(
            padding: const EdgeInsets.all(14),
            children: pastExams.map((e) => _PastExamCard(exam: e)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ExamCard extends StatelessWidget {
  final Map<String, dynamic> exam;
  const _ExamCard({required this.exam});

  @override
  Widget build(BuildContext context) {
    final isFinal = exam['type'] == 'final';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(exam['subject'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A)))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isFinal ? const Color(0xFFFEF0EE) : const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(isFinal ? 'Final' : 'Midterm', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: isFinal ? const Color(0xFFB91C1C) : const Color(0xFF1849A9))),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(children: [
            _InfoChip(icon: Icons.calendar_today, label: exam['date']),
            const SizedBox(width: 8),
            _InfoChip(icon: Icons.access_time, label: exam['time']),
          ]),
          const SizedBox(height: 6),
          Row(children: [
            _InfoChip(icon: Icons.room, label: exam['room']),
            const SizedBox(width: 8),
            _InfoChip(icon: Icons.timer, label: exam['duration']),
          ]),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, size: 12, color: const Color(0xFF888888)),
      const SizedBox(width: 4),
      Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
    ]);
  }
}

class _PastExamCard extends StatelessWidget {
  final Map<String, dynamic> exam;
  const _PastExamCard({required this.exam});

  Color get _gradeColor {
    final g = exam['grade'] as String;
    if (g.startsWith('A')) return const Color(0xFF0F6E56);
    if (g.startsWith('B')) return const Color(0xFF1849A9);
    if (g.startsWith('C')) return const Color(0xFF92400E);
    return const Color(0xFFB91C1C);
  }

  @override
  Widget build(BuildContext context) {
    final pct = (exam['score'] / exam['total'] * 100).toInt();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exam['subject'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                const SizedBox(height: 4),
                Text(exam['date'], style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: pct / 100,
                    backgroundColor: const Color(0xFFF0F0F0),
                    color: _gradeColor,
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Column(
            children: [
              Text(exam['grade'], style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _gradeColor)),
              Text('${exam['score']}/${exam['total']}', style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
            ],
          ),
        ],
      ),
    );
  }
}