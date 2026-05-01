import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../../../../../../widget_cus/button_cus.dart';
import 'invoice_detail_screen.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF4F6F8),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        physics: const BouncingScrollPhysics(),
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          return _HistoryCard(item: transactions[index]);
        },
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.item});

  final Map<String, dynamic> item;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasInvoice = item['ref'] != null;
    final Color tealTheme = isDark
        ? const Color(0xFF00ACC1)
        : const Color(0xFF0097A7);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.05))
            : null,
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextWidget(
                  item['type'],
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              _statusChip(item['status'], isDark),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(
                item['date'],
                fontSize: 12,
                color: isDark ? Colors.white38 : Colors.grey,
              ),
              TextWidget(
                item['amount'],
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: tealTheme,
              ),
            ],
          ),
          const SizedBox(height: 14),
          TextWidget(
            item['desc'],
            fontSize: 13,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
          if (hasInvoice) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1, thickness: 0.8, color: Colors.white10),
            ),
            Row(
              children: [
                Icon(
                  Icons.tag,
                  size: 14,
                  color: isDark ? Colors.white24 : Colors.grey,
                ),
                const SizedBox(width: 4),
                TextWidget(
                  '${item['ref']}',
                  fontSize: 12,
                  color: isDark ? Colors.white38 : Colors.grey,
                ),
                const Spacer(),
                InkWell(
                  onTap: () => _showDetail(context),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.receipt_long_rounded,
                          size: 18,
                          color: tealTheme,
                        ),
                        const SizedBox(width: 6),
                        TextWidget(
                          'Invoice',
                          color: tealTheme,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _statusChip(String status, bool isDark) {
    final bool isCompleted = status == 'Completed';
    final Color color = isCompleted ? Colors.green : Colors.orange;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.15 : 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextWidget(
        status,
        color: isDark ? color.withValues(alpha: 0.8) : color,
        fontSize: 11,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  void _showDetail(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color tealTheme = isDark
        ? const Color(0xFF00ACC1)
        : const Color(0xFF0097A7);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            12,
            24,
            MediaQuery.of(context).padding.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: tealTheme.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.receipt_rounded, color: tealTheme),
                  ),
                  const SizedBox(width: 12),
                  TextWidget(
                    'Transaction Details',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _row('Reference', 'BIU100003512', isDark),
              _row('Date', '01 Jan 2025 • 09:05 AM', isDark),
              _row('Program', 'Software Engineering', isDark),
              _row('Payment Method', 'ABA Mobile App', isDark),
              const Divider(height: 32, color: Colors.white10),
              _row('Tuition Fee', '700.00 USD', isDark),
              _row('Book Fee', '53.00 USD', isDark),
              _row('Admin Fee', '40.00 USD', isDark),
              _row('Scholarship', '20% (76 USD)', isDark, green: true),
              const Divider(height: 32, thickness: 1, color: Colors.white10),
              _row('Total Amount', '653.00 USD', isDark, bold: true, big: true),
              const SizedBox(height: 30),
              MyCustomButton(
                text: 'View Full Invoice',
                width: double.infinity,
                backgroundColor: tealTheme,
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const InvoiceDetailScreen(transactionData: {}),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _row(
    String label,
    String value,
    bool isDark, {
    bool green = false,
    bool bold = false,
    bool big = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            label,
            color: isDark ? Colors.white38 : Colors.grey,
            fontSize: 14,
          ),
          TextWidget(
            value,
            color: green
                ? Colors.greenAccent
                : (isDark ? Colors.white : Colors.black),
            fontWeight: bold || big ? FontWeight.w900 : FontWeight.w600,
            fontSize: big ? 18 : 14,
          ),
        ],
      ),
    );
  }
}

final List<Map<String, dynamic>> transactions = [
  {
    'type': 'Installment Payment',
    'status': 'Processing',
    'amount': '397.00 USD',
    'date': '03 Nov 2025 • 09:05 AM',
    'desc': '• Software Engineering (Year 2, Semester 1)',
    'ref': null,
  },
  {
    'type': 'Installment Payment',
    'status': 'Processing',
    'amount': '397.00 USD',
    'date': '03 Nov 2025 • 08:50 AM',
    'desc': '• Banking and Finance (Year 2, Semester 1)',
    'ref': null,
  },
  {
    'type': 'Full Tuition',
    'status': 'Completed',
    'amount': '653.00 USD',
    'date': '01 Jan 2025 • 09:05 AM',
    'desc': '• Software Engineering (Year 1)',
    'ref': 'BIU100003512',
  },
];
