import 'package:flutter/material.dart';
import 'package:school_app/src/loing_screen/studen_lecturer/student/wallet/top_up_screen.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class TransactionItem {
  final String title;
  final String subtitle;
  final String amount;
  final bool isCredit;
  final String id;
  final String date;
  final String paymentType;
  final String paymentMethod;
  final String? exchangeNote;
  final String? amountReceived;

  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.id,
    required this.date,
    required this.paymentType,
    required this.paymentMethod,
    this.exchangeNote,
    this.amountReceived,
  });
}

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key, required Map<String, Object> transactionData});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  String _activeFilter = 'Last 1 month';

  final List<TransactionItem> _allTransactions = const [
    TransactionItem(
      title: 'Top up',
      subtitle: 'pay via ABA PAY',
      amount: '+ 10,000 KHR',
      isCredit: true,
      id: 'F2025A0013B23A',
      date: 'Aug 04, 2025 - 12:45 PM',
      paymentType: 'Top up',
      paymentMethod: 'ABA KHQR',
      exchangeNote: '1 USD = 4100 KHR',
      amountReceived: '2.00 USD = 8,200 KHR',
    ),
    TransactionItem(
      title: 'Pay for Parking',
      subtitle: 'Charged via Student Card',
      amount: '- 1,000 KHR',
      isCredit: false,
      id: 'F2025A0013B24B',
      date: 'Aug 03, 2025 - 09:30 AM',
      paymentType: 'Payment',
      paymentMethod: 'Student Card',
    ),
    TransactionItem(
      title: 'Top up',
      subtitle: 'pay via ABA PAY',
      amount: '+ 10,000 KHR',
      isCredit: true,
      id: 'F2025A0013B23A',
      date: 'Aug 04, 2025 - 12:45 PM',
      paymentType: 'Top up',
      paymentMethod: 'ABA KHQR',
      exchangeNote: '1 USD = 4100 KHR',
      amountReceived: '2.44 USD = 10,000 KHR',
    ),
    TransactionItem(
      title: 'Pay for Parking',
      subtitle: 'Charged via Student Card',
      amount: '- 1,000 KHR',
      isCredit: false,
      id: 'F2025A0013B24B',
      date: 'Aug 03, 2025 - 09:30 AM',
      paymentType: 'Payment',
      paymentMethod: 'Student Card',
    ),
    TransactionItem(
      title: 'Canteen Purchase',
      subtitle: 'Lunch at Block A',
      amount: '- 8,500 KHR',
      isCredit: false,
      id: 'F2025A0013B25C',
      date: 'Aug 03, 2025 - 12:15 PM',
      paymentType: 'Payment',
      paymentMethod: 'Digital Wallet',
    ),
    TransactionItem(
      title: 'Top up',
      subtitle: 'pay via ACLEDA Mobile',
      amount: '+ 20,000 KHR',
      isCredit: true,
      id: 'F2025A0013B26D',
      date: 'Aug 02, 2025 - 04:20 PM',
      paymentType: 'Top up',
      paymentMethod: 'ACLEDA KHQR',
      exchangeNote: '1 USD = 4100 KHR',
      amountReceived: '4.88 USD = 20,000 KHR',
    ),
  ];

  void _showTransactionDetail(TransactionItem tx) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _TransactionDetailSheet(transaction: tx),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _FilterSheet(
        selected: _activeFilter,
        onApply: (filter) => setState(() => _activeFilter = filter),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final scaffoldBg = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF4F6F9);
    final mainTextColor = isDark ? Colors.white : const Color(0xFF1A1A2E);
    final subTextColor = isDark ? Colors.white60 : Colors.grey;

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: WalletHeader()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: const TopUpButton(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget(
                    'All Transactions',
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: mainTextColor,
                  ),
                  TextButton.icon(
                    onPressed: _showFilterSheet,
                    icon: Icon(Icons.tune, size: 16, color: subTextColor),
                    label: TextWidget(
                      'Filters',
                      color: subTextColor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextWidget(
                'Today',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: subTextColor,
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final tx = _allTransactions[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: _TransactionTile(
                  item: tx,
                  onTap: () => _showTransactionDetail(tx),
                ),
              );
            }, childCount: _allTransactions.length),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class WalletHeader extends StatelessWidget {
  const WalletHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF008080), Color(0xFF006D6D)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15,
            bottom: -1,
            child: Opacity(
              opacity: 0.08,
              child: Image.asset(
                'assets/icon/wallet.png',
                height: 240,
                width: 240,
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                      TextWidget(
                        'Wallet',
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(width: 22),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(1.5),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?u=mon',
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidget(
                            'Welcome,',
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                          TextWidget(
                            'Mon Phanith',
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.3,
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  const DashedDivider(color: Colors.grey),

                  const SizedBox(height: 25),

                  TextWidget(
                    'Your Wallet Balance',
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF2ECC71),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(5),
                        child: const Icon(
                          Icons.attach_money,
                          color: Colors.black,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      TextWidget(
                        '12,000 KHR',
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopUpButton extends StatelessWidget {
  const TopUpButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TopUpScreen()),
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(
                0xFF2D9DA8,
              ).withValues(alpha: isDark ? 0.3 : 0.5),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5CB299), Color(0xFF4399AD)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(Icons.add, color: Colors.white, size: 30),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget(
                      'Top up',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    const SizedBox(height: 4),
                    TextWidget(
                      'Click to top up your wallet',
                      fontSize: 13,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDark ? Colors.white38 : Colors.black45,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final TransactionItem item;
  final VoidCallback onTap;

  const _TransactionTile({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? const Color(0xFF2D9DA8).withValues(alpha: 0.1)
                    : const Color(0xFFE8F8F5),
                border: Border.all(
                  color: const Color(0xFF2D9DA8).withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: const Center(
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFF27AE60),
                  child: Icon(
                    Icons.attach_money,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    item.title,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                  const SizedBox(height: 3),
                  TextWidget(
                    item.subtitle,
                    fontSize: 12,
                    color: isDark ? Colors.white60 : Colors.grey,
                  ),
                ],
              ),
            ),
            TextWidget(
              item.amount,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: item.isCredit
                  ? const Color(0xFF27AE60)
                  : const Color(0xFFE53935),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionDetailSheet extends StatelessWidget {
  final TransactionItem transaction;

  const _TransactionDetailSheet({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1C1C1E) : Colors.white;
    final titleColor = isDark ? Colors.white : const Color(0xFF1A1A2E);
    final dividerColor = isDark ? Colors.white10 : Colors.grey.shade300;
    final noteTextColor = isDark ? Colors.white60 : Colors.black54;
    final noteHighlightColor = isDark ? Colors.white : Colors.black87;

    return DraggableScrollableSheet(
      initialChildSize: 0.58,
      minChildSize: 0.4,
      maxChildSize: 0.85,
      builder: (_, controller) => Container(
        decoration: BoxDecoration(
          color: sheetBg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10, bottom: 4),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Expanded(
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  TextWidget(
                    'Transaction Details',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                  const SizedBox(height: 14),
                  DashedDivider(color: dividerColor),
                  const SizedBox(height: 14),

                  _DetailRow(
                    label: 'Transaction ID :',
                    value: transaction.id,
                    valueBold: true,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    label: 'Transaction date :',
                    value: transaction.date,
                    valueBold: true,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    label: 'Amount :',
                    value: transaction.amount,
                    valueColor: const Color(0xFF27AE60),
                    valueBold: true,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    label: 'Payment Type :',
                    value: transaction.paymentType,
                    valueBold: true,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    label: 'Payment Method :',
                    value: transaction.paymentMethod,
                    valueBold: true,
                    isDark: isDark,
                  ),

                  const SizedBox(height: 14),
                  DashedDivider(color: dividerColor),
                  const SizedBox(height: 14),

                  if (transaction.exchangeNote != null) ...[
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 13,
                          color: noteTextColor,
                          fontFamily: 'Inter',
                        ),
                        children: [
                          const TextSpan(text: 'Note : Exchange rate : '),
                          TextSpan(
                            text: transaction.exchangeNote,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: noteHighlightColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 13,
                          color: noteTextColor,
                          fontFamily: 'Inter',
                        ),
                        children: [
                          const TextSpan(text: 'Amount Received : '),
                          TextSpan(
                            text: transaction.amountReceived,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF27AE60),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool valueBold;
  final bool isDark;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.isDark,
    this.valueColor,
    this.valueBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white54 : Colors.grey,
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: TextWidget(
            value,
            textAlign: TextAlign.right,
            fontSize: 13,
            fontWeight: valueBold ? FontWeight.bold : FontWeight.normal,
            color:
                valueColor ?? (isDark ? Colors.white : const Color(0xFF1A1A2E)),
          ),
        ),
      ],
    );
  }
}

class DashedDivider extends StatelessWidget {
  final Color color;
  final double height;
  final double dashWidth;
  final double dashSpace;

  const DashedDivider({
    super.key,
    this.color = Colors.white24,
    this.height = 1,
    this.dashWidth = 4,
    this.dashSpace = 2,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        final count = (boxWidth / (dashWidth + dashSpace)).floor();

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(count, (_) {
            return SizedBox(
              width: dashWidth,
              height: height,
              child: DecoratedBox(decoration: BoxDecoration(color: color)),
            );
          }),
        );
      },
    );
  }
}

class _FilterSheet extends StatefulWidget {
  final String selected;
  final ValueChanged<String> onApply;

  const _FilterSheet({required this.selected, required this.onApply});

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late String _selected;

  static const List<String> _options = [
    'This month',
    'Last 1 month',
    'Last 3 months',
    'Last 6 months',
  ];

  @override
  void initState() {
    super.initState();
    _selected = widget.selected;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1C1C1E) : Colors.white;
    final titleColor = isDark ? Colors.white : const Color(0xFF1A1A2E);
    final unselectedBox = isDark
        ? const Color(0xFF2C2C2E)
        : const Color(0xFFF5F6F9);
    final selectedBox = const Color(
      0xFF2D9DA8,
    ).withValues(alpha: isDark ? 0.2 : 0.1);
    final dividerColor = isDark ? Colors.white10 : Colors.grey.shade300;
    final clearBtnText = isDark ? Colors.white70 : const Color(0xFF555555);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          TextWidget(
            'Filter Transaction',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: titleColor,
          ),
          const SizedBox(height: 16),
          DashedDivider(color: dividerColor),
          const SizedBox(height: 12),
          ..._options.map((option) {
            final isSelected = option == _selected;
            return GestureDetector(
              onTap: () => setState(() => _selected = option),
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 5),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? selectedBox : unselectedBox,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF2D9DA8)
                        : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF2D9DA8)
                              : (isDark
                                    ? Colors.white24
                                    : Colors.grey.shade400),
                          width: 2,
                        ),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF2D9DA8),
                                ),
                              ),
                            )
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Text(
                      option,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: isSelected
                            ? const Color(0xFF2D9DA8)
                            : (isDark
                                  ? Colors.white70
                                  : const Color(0xFF555555)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          DashedDivider(color: dividerColor),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() => _selected = '');
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: isDark ? Colors.white10 : const Color(0xFFDDDDDD),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: TextWidget(
                    'Clear',
                    fontSize: 15,
                    color: clearBtnText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.onApply(_selected);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D9DA8),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: TextWidget(
                    'Filter',
                    fontSize: 15,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
