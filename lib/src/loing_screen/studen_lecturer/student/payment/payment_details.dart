import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class PaymentDetailScreen extends StatefulWidget {
  final String paymentType;
  final String totalAmount;

  const PaymentDetailScreen({
    super.key,
    required this.paymentType,
    required this.totalAmount,
  });

  @override
  State<PaymentDetailScreen> createState() => _PaymentDetailScreenState();
}

class _PaymentDetailScreenState extends State<PaymentDetailScreen> {
  bool _isSelected = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;


    final Color primaryTeal = isDark
        ? const Color(0xFF00ACC1)
        : const Color(0xFF0097A7);
    final Color backgroundGray = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FB);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textPrimary = isDark ? Colors.white : const Color(0xFF2D2D2D);
    final Color textSecondary = isDark
        ? Colors.white54
        : const Color(0xFF757575);

    return Scaffold(
      backgroundColor: backgroundGray,
      appBar: AppBar(
        backgroundColor: primaryTeal,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title:  TextWidget(
          'Payment Details',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              children: [
                _buildCard(
                  color: cardColor,
                  isDark: isDark,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: primaryTeal.withValues(alpha: 0.2),
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl:
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVnhyay_Zdx0tgpeHDJpc1ViggvFV_I0Dr4w&s',
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: isDark ? Colors.white10 : Colors.grey[200],
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.person, size: 35),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              'Pan Sujeata (ពាន់ សុជាតា)',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: textPrimary,
                            ),
                            const SizedBox(height: 2),
                            TextWidget(
                              'ID : 00053412',
                              fontSize: 13,
                              color: textSecondary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),
                _buildCard(
                  color: cardColor,
                  isDark: isDark,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFFFFC107).withValues(alpha: 0.1)
                              : const Color(0xFFFFF9E6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.credit_card,
                          color: Color(0xFFFFC107),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              'Social Engineering (Year 3)',
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: textPrimary,
                            ),
                            const SizedBox(height: 2),
                            TextWidget(
                              'Program: Bachelor | Shift: Night',
                              fontSize: 12,
                              color: textSecondary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                _sectionTitle('Invoice Summary', textPrimary),

                _buildCard(
                  color: cardColor,
                  isDark: isDark,
                  child: Column(
                    children: [
                      _SummaryRow(
                        label: 'Payment Type',
                        value: widget.paymentType,
                        isDark: isDark,
                      ),
                      _SummaryRow(
                        label: 'Tuition Fee',
                        value: '380.00 USD',
                        isDark: isDark,
                      ),
                      _SummaryRow(
                        label: 'Books & Materials',
                        value: '53.00 USD',
                        isDark: isDark,
                      ),
                      _SummaryRow(
                        label: 'Study Package',
                        value: '40.00 USD',
                        isDark: isDark,
                      ),
                      _SummaryRow(
                        label: 'Scholarship',
                        value: '20% (76 USD)',
                        isDark: isDark,
                        valueColor: Colors.redAccent,
                      ),
                      const Divider(
                        height: 28,
                        thickness: 0.8,
                        color: Colors.white10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextWidget(
                            'Total Amount',
                            fontWeight: FontWeight.bold,
                            color: textPrimary,
                            fontSize: 15,
                          ),
                          TextWidget(
                            widget.totalAmount,
                            fontWeight: FontWeight.w900,
                            fontSize: 19,
                            color: primaryTeal,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                _sectionTitle('Payment Method', textPrimary),

                _buildCard(
                  color: cardColor,
                  isDark: isDark,
                  isSelected: _isSelected,
                  onTap: () => setState(() => _isSelected = !_isSelected),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Image.asset(
                          'assets/icon/aba.png',
                          width: 25,
                          height: 25,
                          errorBuilder: (c, e, s) => const Icon(
                            Icons.qr_code,
                            color: Color(0xFF003087),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextWidget(
                              'ABA KHQR',
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: textPrimary,
                            ),
                            TextWidget(
                              'Scan to pay via ABA Mobile',
                              fontSize: 11,
                              color: textSecondary,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        _isSelected
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: _isSelected
                            ? primaryTeal
                            : textSecondary.withValues(alpha: 0.3),
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              MediaQuery.of(context).padding.bottom + 16,
            ),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                  blurRadius: 15,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: _isSelected ? () {} : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryTeal,
                disabledBackgroundColor: isDark
                    ? Colors.white10
                    : Colors.grey.shade300,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: TextWidget(
                'Confirm Pay ${widget.totalAmount}',
                color: _isSelected
                    ? Colors.white
                    : (isDark ? Colors.white24 : Colors.grey.shade500),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: TextWidget(
        title,
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }

  Widget _buildCard({
    required Widget child,
    required Color color,
    required bool isDark,
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF0097A7).withValues(alpha: 0.5)
                : (isDark
                      ? Colors.white.withValues(alpha: 0.05)
                      : Colors.transparent),
            width: 1.5,
          ),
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
        child: child,
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.isDark,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget(
            label,
            color: isDark ? Colors.white54 : Colors.grey.shade600,
            fontSize: 13.5,
          ),
          TextWidget(
            value,
            color: valueColor ?? (isDark ? Colors.white70 : Colors.black87),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
