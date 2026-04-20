import 'package:flutter/material.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  final List<Map<String, dynamic>> surveys = [
    {
      'title': 'ការវាយតម្លៃគ្រូបង្រៀន',
      'subject': 'ភាសាសរសេរកម្មវិធីជំជំ ២',
      'deadline': '30-11-2024',
      'status': 'pending',
      'questions': 10,
    },
    {
      'title': 'ការពេញចិត្តនឹងមហាវិទ្យាល័យ',
      'subject': 'ទូទៅ',
      'deadline': '15-11-2024',
      'status': 'completed',
      'questions': 15,
    },
    {
      'title': 'ការវាយតម្លៃមុខវិជ្ជា',
      'subject': 'ការគ្រប់គ្រងប្រព័ន្ធ',
      'deadline': '20-11-2024',
      'status': 'pending',
      'questions': 8,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final pending = surveys.where((s) => s['status'] == 'pending').toList();
    final completed = surveys.where((s) => s['status'] == 'completed').toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('ការស្ទង់មតិ', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Stats
          Row(
            children: [
              _SurveyStatCard(label: 'រង់ចាំ', value: pending.length, bg: const Color(0xFFFFF8E6), fg: const Color(0xFF92400E)),
              const SizedBox(width: 8),
              _SurveyStatCard(label: 'បំពេញហើយ', value: completed.length, bg: const Color(0xFFE8F7F3), fg: const Color(0xFF0F6E56)),
            ],
          ),
          const SizedBox(height: 16),

          if (pending.isNotEmpty) ...[
            const Text('រង់ចាំបំពេញ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
            const SizedBox(height: 10),
            ...pending.map((s) => _SurveyCard(survey: s, onTap: () => _openSurvey(context, s))),
            const SizedBox(height: 16),
          ],

          if (completed.isNotEmpty) ...[
            const Text('បំពេញហើយ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
            const SizedBox(height: 10),
            ...completed.map((s) => _SurveyCard(survey: s, onTap: null)),
          ],
        ],
      ),
    );
  }

  void _openSurvey(BuildContext context, Map<String, dynamic> survey) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => _SurveyDetailScreen(survey: survey)));
  }
}

class _SurveyStatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color bg, fg;
  const _SurveyStatCard({required this.label, required this.value, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
      child: Column(children: [
        Text('$value', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: fg)),
        Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
      ]),
    ),
  );
}

class _SurveyCard extends StatelessWidget {
  final Map<String, dynamic> survey;
  final VoidCallback? onTap;
  const _SurveyCard({required this.survey, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPending = survey['status'] == 'pending';
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: isPending ? const Color(0xFFFFF8E6) : const Color(0xFFE8F7F3), borderRadius: BorderRadius.circular(10)),
              child: Icon(Icons.poll_outlined, color: isPending ? const Color(0xFF92400E) : const Color(0xFF0F6E56), size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(survey['title'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                  const SizedBox(height: 3),
                  Text(survey['subject'], style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                  const SizedBox(height: 3),
                  Text('${survey['questions']} សំណួរ • ផុតកំណត់: ${survey['deadline']}', style: const TextStyle(fontSize: 10, color: Color(0xFFAAAAAA))),
                ],
              ),
            ),
            if (isPending)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFF1E7A6E), borderRadius: BorderRadius.circular(8)),
                child: const Text('បំពេញ', style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w500)),
              )
            else
              const Icon(Icons.check_circle, color: Color(0xFF0F6E56), size: 22),
          ],
        ),
      ),
    );
  }
}

// Simple survey form screen
class _SurveyDetailScreen extends StatefulWidget {
  final Map<String, dynamic> survey;
  const _SurveyDetailScreen({required this.survey});

  @override
  State<_SurveyDetailScreen> createState() => _SurveyDetailScreenState();
}

class _SurveyDetailScreenState extends State<_SurveyDetailScreen> {
  final Map<int, int> _answers = {};
  final List<Map<String, dynamic>> _questions = [
    {'q': 'តើអ្នកពេញចិត្តនឹងការបង្រៀនប៉ុណ្ណា?', 'options': ['ល្អណាស់', 'ល្អ', 'មធ្យម', 'មិនល្អ']},
    {'q': 'គ្រូបង្ហាញជំនាញច្បាស់ប៉ុណ្ណា?', 'options': ['ច្បាស់ណាស់', 'ច្បាស់', 'មធ្យម', 'មិនច្បាស់']},
    {'q': 'ខ្លឹមសារសិក្សាស័ក្តិសម?', 'options': ['ស័ក្តិសម', 'ស័ក្តិសម', 'មធ្យម', 'មិនស័ក្តិសម']},
  ];

  @override
  Widget build(BuildContext context) {
    final allAnswered = _answers.length == _questions.length;
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: Text(widget.survey['title'], style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: List.generate(_questions.length, (i) {
                final q = _questions[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${i + 1}. ${q['q']}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF1A1A1A))),
                      const SizedBox(height: 10),
                      ...(q['options'] as List<String>).asMap().entries.map((entry) {
                        final isSelected = _answers[i] == entry.key;
                        return GestureDetector(
                          onTap: () => setState(() => _answers[i] = entry.key),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFE8F7F3) : const Color(0xFFF8F9FA),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: isSelected ? const Color(0xFF1E7A6E) : const Color(0xFFE0E0E0), width: isSelected ? 1.5 : 0.5),
                            ),
                            child: Row(children: [
                              Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked, size: 16, color: isSelected ? const Color(0xFF1E7A6E) : const Color(0xFFAAAAAA)),
                              const SizedBox(width: 8),
                              Text(entry.value, style: TextStyle(fontSize: 12, color: isSelected ? const Color(0xFF0F6E56) : const Color(0xFF444444))),
                            ]),
                          ),
                        );
                      }),
                    ],
                  ),
                );
              }),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: allAnswered ? () { Navigator.pop(context); Navigator.pop(context); } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E7A6E),
                  disabledBackgroundColor: const Color(0xFFCCCCCC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
                child: const Text('ដាក់ស្នើ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}