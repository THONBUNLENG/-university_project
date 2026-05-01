import 'package:flutter/material.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/payment/payment_details.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/payment/payment_history_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTeal = isDark
        ? const Color(0xFF00ACC1)
        : const Color(0xFF0097A7);

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: primaryTeal,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: TextWidget(
          'Curriculum Payment',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          indicatorSize: TabBarIndicatorSize.label,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withValues(alpha: 0.6),
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          tabs: const [
            Tab(text: 'Current Payment'),
            Tab(text: 'Payment History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [PaymentTabView(), PaymentHistoryScreen()],
      ),
    );
  }
}

class PaymentTabView extends StatefulWidget {
  const PaymentTabView({super.key});

  @override
  State<PaymentTabView> createState() => _PaymentTabViewState();
}

class _PaymentTabViewState extends State<PaymentTabView> {
  int _selectedOption = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTeal = isDark
        ? const Color(0xFF00ACC1)
        : const Color(0xFF0097A7);

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildCourseHeader(primaryTeal, isDark),
              const SizedBox(height: 28),
              TextWidget(
                'Select Payment Plan',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : const Color(0xFF2D2D2D),
              ),
              const SizedBox(height: 14),
              _PaymentOption(
                label: 'Pay in installments',
                amount: '304.00 USD',
                index: 0,
                isSelected: _selectedOption == 0,
                onChanged: (val) => setState(() => _selectedOption = val),
              ),
              const SizedBox(height: 12),
              _PaymentOption(
                label: 'Full Semester',
                amount: '560.00 USD',
                index: 1,
                isSelected: _selectedOption == 1,
                onChanged: (val) => setState(() => _selectedOption = val),
              ),
            ],
          ),
        ),
        _buildBottomButton(primaryTeal, isDark),
      ],
    );
  }

  Widget _buildCourseHeader(Color primaryTeal, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.05))
            : null,
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  'Social Engineering (Year 3)',
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
                const SizedBox(height: 6),
                TextWidget(
                  'Bachelor Degree | Independent Stage',
                  fontSize: 13,
                  color: isDark ? Colors.white54 : Colors.grey.shade600,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: primaryTeal.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextWidget(
              '20% Off',
              fontSize: 12,
              color: primaryTeal,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(Color primaryTeal, bool isDark) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          String type = _selectedOption == 0 ? 'Installments' : 'Full Semester';
          String amount = _selectedOption == 0 ? '304.00 USD' : '560.00 USD';
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PaymentDetailScreen(paymentType: type, totalAmount: amount),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryTeal,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextWidget(
              'Proceed to details',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            SizedBox(width: 10),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String label;
  final String amount;
  final int index;
  final bool isSelected;
  final Function(int) onChanged;

  const _PaymentOption({
    required this.label,
    required this.amount,
    required this.index,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTeal = isDark
        ? const Color(0xFF00ACC1)
        : const Color(0xFF0097A7);

    return GestureDetector(
      onTap: () => onChanged(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryTeal.withValues(alpha: isDark ? 0.1 : 0.05)
              : (isDark ? const Color(0xFF1E1E1E) : Colors.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? primaryTeal
                : (isDark ? Colors.white10 : Colors.grey.shade200),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Custom Radio Circle
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? primaryTeal : Colors.grey.shade400,
                  width: isSelected ? 6 : 1.5,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextWidget(
                label,
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected
                    ? primaryTeal
                    : (isDark ? Colors.white70 : Colors.black87),
              ),
            ),
            TextWidget(
              amount,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : const Color(0xFF1A1A2E),
            ),
          ],
        ),
      ),
    );
  }
}
