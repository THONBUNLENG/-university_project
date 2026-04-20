import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  String _selectedSemester = 'ឆមាស ១ - ២០២៤';
  final List<String> _semesters = ['ឆមាស ១ - ២០២៤', 'ឆមាស ២ - ២០២៣', 'ឆមាស ១ - ២០២៣'];

  final List<Map<String, dynamic>> results = [
    {'subject': 'ភាសាសរសេរកម្មវិធីជំជំ ២', 'midterm': 42, 'final': 45, 'total': 87, 'grade': 'A', 'credit': 3},
    {'subject': 'ការគ្រប់គ្រងប្រព័ន្ធព័ត៌មាន', 'midterm': 38, 'final': 40, 'total': 78, 'grade': 'B+', 'credit': 3},
    {'subject': 'គណិតវិទ្យា', 'midterm': 44, 'final': 47, 'total': 91, 'grade': 'A+', 'credit': 4},
    {'subject': 'ភាសាអង់គ្លេស', 'midterm': 35, 'final': 37, 'total': 72, 'grade': 'B', 'credit': 2},
    {'subject': 'ការស្រាវជ្រាវ', 'midterm': 40, 'final': 43, 'total': 83, 'grade': 'A', 'credit': 3},
  ];

  double get _gpa {
    final gradePoints = results.map((r) {
      final g = r['grade'] as String;
      double pt = 0;
      if (g == 'A+') pt = 4.0;
      else if (g == 'A') pt = 4.0;
      else if (g == 'B+') pt = 3.5;
      else if (g == 'B') pt = 3.0;
      else if (g == 'C+') pt = 2.5;
      else if (g == 'C') pt = 2.0;
      return pt * (r['credit'] as int);
    }).reduce((a, b) => a + b);
    final totalCredits = results.fold<int>(0, (s, r) => s + (r['credit'] as int));
    return gradePoints / totalCredits;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('លទ្ធផលសិក្សា', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Semester picker
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5)),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedSemester,
                isExpanded: true,
                style: const TextStyle(fontSize: 13, color: Color(0xFF1A1A1A)),
                items: _semesters.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _selectedSemester = v!),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // GPA card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E7A6E),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('GPA បច្ចុប្បន្ន', style: TextStyle(fontSize: 12, color: Colors.white70)),
                      const SizedBox(height: 4),
                      Text(_gpa.toStringAsFixed(2), style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: Colors.white)),
                      const Text('/ 4.00', style: TextStyle(fontSize: 12, color: Colors.white60)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _GpaItem(label: 'ចំណុច', value: results.fold<int>(0, (s, r) => s + (r['total'] as int)).toString()),
                    const SizedBox(height: 8),
                    _GpaItem(label: 'Credit', value: results.fold<int>(0, (s, r) => s + (r['credit'] as int)).toString()),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const Text('លទ្ធផលម្ចាស់', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
          const SizedBox(height: 10),

          // Table header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(color: const Color(0xFFE8F7F3), borderRadius: BorderRadius.circular(8)),
            child: Row(
              children: const [
                Expanded(flex: 4, child: Text('មុខវិជ្ជា', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF0F6E56)))),
                Expanded(flex: 2, child: Text('កណ្តាល', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF0F6E56)))),
                Expanded(flex: 2, child: Text('បញ្ចប់', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF0F6E56)))),
                Expanded(flex: 2, child: Text('សរុប', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF0F6E56)))),
                Expanded(flex: 1, child: Text('G', textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF0F6E56)))),
              ],
            ),
          ),
          ...results.map((r) => _ResultRow(result: r)),
        ],
      ),
    );
  }
}

class _GpaItem extends StatelessWidget {
  final String label, value;
  const _GpaItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(label, style: const TextStyle(fontSize: 10, color: Colors.white60)),
      Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
    ],
  );
}

class _ResultRow extends StatelessWidget {
  final Map<String, dynamic> result;
  const _ResultRow({required this.result});

  Color get _gradeColor {
    final g = result['grade'] as String;
    if (g.startsWith('A')) return const Color(0xFF0F6E56);
    if (g.startsWith('B')) return const Color(0xFF1849A9);
    return const Color(0xFF92400E);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0), width: 0.5))),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text(result['subject'], style: const TextStyle(fontSize: 11, color: Color(0xFF1A1A1A)), overflow: TextOverflow.ellipsis)),
          Expanded(flex: 2, child: Text('${result['midterm']}/50', textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Color(0xFF888888)))),
          Expanded(flex: 2, child: Text('${result['final']}/50', textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Color(0xFF888888)))),
          Expanded(flex: 2, child: Text('${result['total']}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A)))),
          Expanded(flex: 1, child: Text(result['grade'], textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _gradeColor))),
        ],
      ),
    );
  }
}