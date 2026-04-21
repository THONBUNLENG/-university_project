import 'package:flutter/material.dart';
class PaymentDetailScreen extends StatefulWidget {
  const PaymentDetailScreen({super.key});

  @override
  State<PaymentDetailScreen> createState() => _PaymentDetailScreenState();
}

class _PaymentDetailScreenState extends State<PaymentDetailScreen> {
  int _selectedPaymentMethod = 0;

  final List<Map<String, dynamic>> paymentMethods = const [
    {
      'name': 'ABA KHQR',
      'desc': 'ទូទូទាត់តាមមុខវិធីធនាគារសហាតិ KHQR',
      'color': Color(0xFF003087),
      'accentColor': Color(0xFFE31837),
      'icon': 'ABA',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D9DA8),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'ការទូទាត់លម្អិត',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // ── Student Info Card ──
                _buildCard(
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.grey.shade200,
                        backgroundImage: null,
                        child: ClipOval(
                          child: Image.network(
                            'https://i.pravatar.cc/100?img=47',
                            width: 52,
                            height: 52,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const Icon(
                              Icons.person,
                              size: 28,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'ពាន់ សុជាតា',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'ID : 00053412',
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Course Info Card ──
                _buildCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3CD),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.credit_card,
                          color: Color(0xFFFFC107),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'វគ្គ វិស្វកម្មសហវ័ន (ឆ្នាំ ៣)',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1A2E),
                              ),
                            ),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  'កម្រិតសិក្សា: ',
                                  style: TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                                Text(
                                  'បរិញ្ញាបត្រ',
                                  style: TextStyle(fontSize: 11, color: Colors.black87),
                                ),
                                Text(
                                  '  |  ',
                                  style: TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                                Text(
                                  'ដំណាក់កាល: ',
                                  style: TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                                Text(
                                  'ឯករាជ្យ',
                                  style: TextStyle(fontSize: 11, color: Colors.black87),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Payment Summary Card ──
                _buildCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ព័ត៌មានលម្អិត',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _SummaryRow(label: 'ប្រភេទបង់ប្រាក់', value: 'បង់ជាតាមគ្នា'),
                      const SizedBox(height: 10),
                      _SummaryRow(label: 'តម្លៃសិក្សា', value: '380.00 USD'),
                      const SizedBox(height: 10),
                      _SummaryRow(label: 'តម្លៃហ្វឹកហាត', value: '53.00 USD'),
                      const SizedBox(height: 10),
                      _SummaryRow(label: 'ការបង់សិក្សា', value: '40.00 USD'),
                      const SizedBox(height: 10),
                      _SummaryRow(
                        label: 'អាហារូបករណ៍',
                        value: '20% ( 76 USD )',
                        valueColor: const Color(0xFF2D9DA8),
                      ),
                      const SizedBox(height: 14),
                      const Divider(color: Color(0xFFEEEEEE)),
                      const SizedBox(height: 10),
                      _SummaryRow(
                        label: 'សរុប',
                        value: '397.00 USD',
                        isBold: true,
                        labelBold: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Payment Method ──
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'វិធីសាស្រ្តទូទាត់ប្រាក់',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                ...List.generate(paymentMethods.length, (index) {
                  final method = paymentMethods[index];
                  final selected = _selectedPaymentMethod == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedPaymentMethod = index),
                    child: _buildCard(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          // ABA Logo
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: method['color'] as Color,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Stack(
                              children: [
                                Center(
                                  child: Text(
                                    method['icon'] as String,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    height: 14,
                                    decoration: BoxDecoration(
                                      color: method['accentColor'] as Color,
                                      borderRadius: const BorderRadius.vertical(
                                        bottom: Radius.circular(10),
                                      ),
                                    ),
                                    child: const Center(
                                      child: Text(
                                        'KHQR',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 7,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  method['name'] as String,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1A1A2E),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  method['desc'] as String,
                                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          // Checkmark
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF2D9DA8)
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: selected
                                ? const Icon(Icons.check, color: Colors.white, size: 16)
                                : null,
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 16),
              ],
            ),
          ),

          // ── Bottom Pay Button ──
          Container(
            width: double.infinity,
            color: const Color(0xFF2D9DA8),
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
            child: SafeArea(
              top: false,
              child: GestureDetector(
                onTap: () {},
                child: const Text(
                  'បង់ប្រាក់តំរូវនេះ: 397.00 USD',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard({
    required Widget child,
    EdgeInsets padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;
  final bool labelBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
    this.labelBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: labelBold ? const Color(0xFF1A1A2E) : Colors.grey.shade600,
            fontWeight: labelBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: valueColor ?? const Color(0xFF1A1A2E),
          ),
        ),
      ],
    );
  }
}