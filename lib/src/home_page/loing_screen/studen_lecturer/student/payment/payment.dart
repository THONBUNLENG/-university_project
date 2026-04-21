import 'package:flutter/material.dart';

class InvoiceDetailScreen extends StatelessWidget {
  final Map<String, dynamic> transactionData;

  const InvoiceDetailScreen({
    super.key,
    required this.transactionData,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Safe data
    String displayDate = transactionData['date']?.toString() ?? 'N/A';
    if (displayDate.contains('•')) {
      displayDate = displayDate.split('•')[0].trim();
    }

    String ref = transactionData['ref']?.toString() ?? 'N/A';
    String amount = transactionData['amount']?.toString() ?? '0.00';

    Color statusColor =
    transactionData['statusColor'] is Color
        ? transactionData['statusColor']
        : Colors.grey;

    String statusLabel =
        transactionData['statusLabel']?.toString() ?? 'Unknown';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D9DA8),
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'វិក្កយបត្រ',
          style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// -------- CARD --------
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        /// HEADER
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                            color: Color(0xFF2D9DA8),
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(15)),
                          ),
                          child: Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: Colors.white,
                                child: Icon(Icons.school,
                                    color: Color(0xFF2D9DA8)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'សាកលវិទ្យាល័យ ប៊ីយូធីអ្វើ',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13),
                                    ),
                                    Text(
                                      'BELTEI INTERNATIONAL UNIVERSITY',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// BODY
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              _buildRow('លេខវិក្កយបត្រ', ref),
                              _buildRow('កាលបរិច្ឆេទ', displayDate),

                              const Divider(height: 30),

                              _buildItemRow(
                                  'តម្លៃសិក្សាសរុប', '700.00 USD'),
                              _buildItemRow(
                                  'អាហារូបករណ៍ (20%)', '-140.00 USD',
                                  isDiscount: true),
                              _buildItemRow(
                                  'ថ្លៃសេវាផ្សេងៗ', '93.00 USD'),

                              const Divider(height: 30),

                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'សរុបការទូទាត់',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  Text(
                                    amount,
                                    style: const TextStyle(
                                      color: Color(0xFF2D9DA8),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _buildStatusInfo(statusColor, statusLabel),
                ],
              ),
            ),
          ),

          _buildActionButtons(),
        ],
      ),
    );
  }

  /// -------- HELPERS --------

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildItemRow(String label, String value,
      {bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: isDiscount ? Colors.red : Colors.black,
              fontWeight:
              isDiscount ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusInfo(Color statusColor, String statusLabel) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('ស្ថានភាពការទូទាត់',
              style: TextStyle(fontSize: 13)),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              statusLabel,
              style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 35),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: const Offset(0, -2)
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share, color: Color(0xFF2D9DA8)),
              label: const Text('ចែករំលែក',
                  style: TextStyle(color: Color(0xFF2D9DA8))),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download, color: Colors.white),
              label: const Text('ទាញយក'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2D9DA8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}