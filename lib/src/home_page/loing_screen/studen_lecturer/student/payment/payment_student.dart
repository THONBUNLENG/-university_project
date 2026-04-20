import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/payment/payment.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/payment/payment_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'កម្មវិធីសិក្សា',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D9DA8)),
        useMaterial3: true,
        fontFamily: 'Khmer',
      ),
      home: const PaymentScreen(),
    );
  }
}

// ---- Main Payment Screen with Tabs ----
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D9DA8),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'កម្មវិធីសិក្សា',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(fontSize: 14),
          tabs: const [
            Tab(text: 'ការទូទាត់បច្ចុប្បន្ន'),
            Tab(text: 'ប្រវត្តិការទូទាត់'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          PaymentTabView(),
          HistoryTabView(),
        ],
      ),
    );
  }
}

// ---- Tab 1: Payment ----
class PaymentTabView extends StatefulWidget {
  const PaymentTabView({super.key});

  @override
  State<PaymentTabView> createState() => _PaymentTabViewState();
}

class _PaymentTabViewState extends State<PaymentTabView> {
  int _selectedOption = 0; // 0 = installment, 1 = full

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          // Course Title Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      children: [
                        Text(
                          'វគ្គ វិស្វកម្មសហវ័ន (ឆ្នាំ ៣)',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Text(
                      'កម្រិតសិក្សា: បរិញ្ញាបត្រ  |  ដំណាក់កាល: ឯករាជ្យ',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F8F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.school, size: 14, color: Color(0xFF2D9DA8)),
                    SizedBox(width: 4),
                    Text(
                      '20%',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF2D9DA8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
          const Text(
            'សូចរើសសម្រាប់ការទូទាត់ប្រាក់លម្អិតអ្នក',
            style: TextStyle(fontSize: 13, color: Colors.black87),
          ),
          const SizedBox(height: 12),

          // Option 1: Installment
          _PaymentOption(
            label: 'បង់ជាតាមគ្នា',
            amount: '304.00 USD',
            selected: _selectedOption == 0,
            onTap: () => setState(() => _selectedOption = 0),
          ),
          const SizedBox(height: 10),

          // Option 2: Full
          _PaymentOption(
            label: 'បង់ជាស្ទង់',
            amount: '560.00 USD',
            selected: _selectedOption == 1,
            onTap: () => setState(() => _selectedOption = 1),
          ),

          const SizedBox(height: 24),

          // Proceed Button
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>PaymentDetailScreen()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D9DA8),
              foregroundColor: Colors.white, // កំណត់ពណ៌អក្សរ និង Icon ក្នុងពេលតែមួយ
              minimumSize: const Size(double.infinity, 48), // កំណត់ទំហំនៅទីនេះ
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'បន្តទៅបង់ប្រាក់',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 8), // បន្ថែមគម្លាតរវាងអក្សរ និងព្រួញ
                Icon(Icons.arrow_forward, size: 18),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String label;
  final String amount;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.label,
    required this.amount,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE6F7F8) : Colors.white,
          border: Border.all(
            color: selected ? const Color(0xFF2D9DA8) : Colors.grey.shade300,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: selected,
              onChanged: (_) => onTap(),
              activeColor: const Color(0xFF2D9DA8),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: selected ? const Color(0xFF2D9DA8) : Colors.black87,
                  fontWeight:
                  selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            Text(
              amount,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- Tab 2: History ----
class HistoryTabView extends StatelessWidget {
  const HistoryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> transactions = [
      {
        'type': 'បង់ជាតាមគ្នា',
        'statusLabel': 'កំពុងដំណើរ',
        'statusColor': Colors.green,
        'statusBg': const Color(0xFFE8F5E9),
        'date': '០៣ វិច្ឆិក ២០២៥ • 09:05 AM',
        'amount': '397.00 USD',
        'desc': '• វគ្គ វិស្វកម្មសហវ័ន (ឆ្នាំ ២, ខែ​សិហា ៩)',
        'ref': null,
      },
      {
        'type': 'បង់ជាតាមគ្នា',
        'statusLabel': 'កំពុងដំណើរ',
        'statusColor': Colors.green,
        'statusBg': const Color(0xFFE8F5E9),
        'date': '០៣ វិច្ឆិក ២០២៥ • 08:50 AM',
        'amount': '397.00 USD',
        'desc': '• វគ្គ បរិញ្ញាត្រ និងធនាគារ (ឆ្នាំ ២, ខែ​សិហា ៩)',
        'ref': null,
      },
      {
        'type': 'បង់ជាស្ទង់',
        'statusLabel': 'បានបង់ប្រាក់',
        'statusColor': const Color(0xFF0077B6),
        'statusBg': const Color(0xFFE3F2FD),
        'date': '០១ មករា ២០២៥ • 09:05 AM',
        'amount': '653.00 USD',
        'desc': '• វគ្គ វិស្វកម្មសហវ័ន (ឆ្នាំ ១)',
        'ref': 'BIU100003512',
      },
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: transactions.length,
      separatorBuilder: (_, __) => const Divider(height: 24),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        return _HistoryCard(transaction: tx);
      },
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final Map<String, dynamic> transaction;

  const _HistoryCard({required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        transaction['type'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: transaction['statusBg'],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          transaction['statusLabel'],
                          style: TextStyle(
                            fontSize: 11,
                            color: transaction['statusColor'],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    transaction['date'],
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Text(
              transaction['amount'],
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Description
        Text(
          transaction['desc'],
          style: const TextStyle(fontSize: 13, color: Colors.black87),
        ),

        if (transaction['ref'] != null) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                'លេខទូរ : ${transaction['ref']}',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>InvoiceDetailScreen(transactionData: {},)));
                },
                child: Row(
                  children: const [
                    Icon(Icons.receipt_long,
                        size: 16, color: Color(0xFF2D9DA8)),
                    SizedBox(width: 4),
                    Text(
                      'វិក្កយបត្រ',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF2D9DA8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
