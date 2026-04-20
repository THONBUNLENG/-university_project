import 'package:flutter/material.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> {
  final List<Map<String, dynamic>> leaveHistory = [
    {
      'type': 'ឈឺ',
      'startDate': '01-10-2024',
      'endDate': '02-10-2024',
      'days': 2,
      'status': 'approved',
      'reason': 'គ្រុនក្តៅ',
    },
    {
      'type': 'កិច្ចការផ្ទាល់ខ្លួន',
      'startDate': '15-09-2024',
      'endDate': '15-09-2024',
      'days': 1,
      'status': 'pending',
      'reason': 'ទៅធ្វើការ',
    },
    {
      'type': 'គ្រួសារ',
      'startDate': '05-08-2024',
      'endDate': '07-08-2024',
      'days': 3,
      'status': 'rejected',
      'reason': 'ការអាពាហ៍ពិពាហ៍',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E7A6E),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'សំណើរច្បាប់',
          style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () => _showLeaveRequestDialog(),
              icon: const Icon(Icons.add, size: 14),
              label: const Text('សុំច្បាប់', style: TextStyle(fontSize: 12)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF1E7A6E),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Summary
          Row(
            children: [
              _SummaryCard(label: 'អនុម័ត', value: leaveHistory.where((l) => l['status'] == 'approved').length, bg: const Color(0xFFE8F7F3), fg: const Color(0xFF0F6E56)),
              const SizedBox(width: 8),
              _SummaryCard(label: 'រង់ចាំ', value: leaveHistory.where((l) => l['status'] == 'pending').length, bg: const Color(0xFFFFF8E6), fg: const Color(0xFF92400E)),
              const SizedBox(width: 8),
              _SummaryCard(label: 'បដិសេធ', value: leaveHistory.where((l) => l['status'] == 'rejected').length, bg: const Color(0xFFFEF0EE), fg: const Color(0xFFB91C1C)),
            ],
          ),
          const SizedBox(height: 16),
          const Text('ប្រវត្តិសុំច្បាប់', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
          const SizedBox(height: 10),
          ...leaveHistory.map((leave) => _LeaveCard(leave: leave)),
        ],
      ),
    );
  }

  void _showLeaveRequestDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => const _LeaveRequestSheet(),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final int value;
  final Color bg;
  final Color fg;
  const _SummaryCard({required this.label, required this.value, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Text('$value', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: fg)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF888888))),
          ],
        ),
      ),
    );
  }
}

class _LeaveCard extends StatelessWidget {
  final Map<String, dynamic> leave;
  const _LeaveCard({required this.leave});

  Color get _statusBg => leave['status'] == 'approved' ? const Color(0xFFE8F7F3) : leave['status'] == 'pending' ? const Color(0xFFFFF8E6) : const Color(0xFFFEF0EE);
  Color get _statusFg => leave['status'] == 'approved' ? const Color(0xFF0F6E56) : leave['status'] == 'pending' ? const Color(0xFF92400E) : const Color(0xFFB91C1C);
  String get _statusLabel => leave['status'] == 'approved' ? 'អនុម័ត' : leave['status'] == 'pending' ? 'រង់ចាំ' : 'បដិសេធ';

  @override
  Widget build(BuildContext context) {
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
                Text(leave['type'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                const SizedBox(height: 4),
                Text('${leave['startDate']} - ${leave['endDate']}', style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
                const SizedBox(height: 3),
                Text('${leave['days']} ថ្ងៃ • ${leave['reason']}', style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: _statusBg, borderRadius: BorderRadius.circular(20)),
            child: Text(_statusLabel, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: _statusFg)),
          ),
        ],
      ),
    );
  }
}

class _LeaveRequestSheet extends StatefulWidget {
  const _LeaveRequestSheet();

  @override
  State<_LeaveRequestSheet> createState() => _LeaveRequestSheetState();
}

class _LeaveRequestSheetState extends State<_LeaveRequestSheet> {
  String _selectedType = 'ឈឺ';
  final List<String> _types = ['ឈឺ', 'គ្រួសារ', 'កិច្ចការផ្ទាល់ខ្លួន', 'ពិធីបុណ្យ'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: const Color(0xFFDDDDDD), borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            const Text('សុំច្បាប់ថ្មី', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            const Text('ប្រភេទ', style: TextStyle(fontSize: 12, color: Color(0xFF888888))),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFDDDDDD))), contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10)),
              items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 13)))).toList(),
              onChanged: (v) => setState(() => _selectedType = v!),
            ),
            const SizedBox(height: 12),
            const Text('មូលហេតុ', style: TextStyle(fontSize: 12, color: Color(0xFF888888))),
            const SizedBox(height: 6),
            TextFormField(
              maxLines: 3,
              decoration: InputDecoration(hintText: 'សរសេរមូលហេតុ...', hintStyle: const TextStyle(fontSize: 12, color: Color(0xFFAAAAAA)), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFDDDDDD))), contentPadding: const EdgeInsets.all(12)),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E7A6E), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 13), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), elevation: 0),
                child: const Text('ដាក់ស្នើ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}