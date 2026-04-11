import 'package:flutter/material.dart';
class AlertItem {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final String? badge;
  final Color? badgeColor;
  final bool hasGreenDot;

  const AlertItem({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    this.badge,
    this.badgeColor,
    this.hasGreenDot = false,
  });
}

class AlertGroup {
  final String label;
  final List<AlertItem> items;
  const AlertGroup({required this.label, required this.items});
}

class TxItem {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;

  const TxItem({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
  });
}

class TxGroup {
  final String label;
  final List<TxItem> items;
  const TxGroup({required this.label, required this.items});
}

const _alertGroups = [
  AlertGroup(label: 'Today', items: [
    AlertItem(
      icon: Icons.school_outlined,
      iconBg: Color(0xFFE8F4FB),
      title: 'Attendance Alert',
      subtitle: 'You was marked absent on Section 1',
      badge: 'Absent',
      badgeColor: Color(0xFFE53935),
    ),
    AlertItem(
      icon: Icons.school_outlined,
      iconBg: Color(0xFFE8F4FB),
      title: 'Attendance Alert',
      subtitle: 'You was marked permission day',
      badge: 'Permission',
      badgeColor: Color(0xFF2D9DA8),
    ),
  ]),
  AlertGroup(label: 'August 25, 2025', items: [
    AlertItem(
      icon: Icons.close,
      iconBg: Color(0xFFFCECEC),
      title: 'Heng Chhunlay',
      subtitle: 'Your lecturer assign you',
      hasGreenDot: true,
    ),
    AlertItem(
      icon: Icons.link,
      iconBg: Color(0xFFFFF3E0),
      title: 'My Group II',
      subtitle: 'Pich left the group',
      hasGreenDot: true,
    ),
  ]),
  AlertGroup(label: 'August 01, 2025', items: [
    AlertItem(
      icon: Icons.attach_file,
      iconBg: Color(0xFFF3F0FF),
      title: 'My Group I',
      subtitle: 'Dara ask to join your group',
      hasGreenDot: true,
    ),
    AlertItem(
      icon: Icons.school_outlined,
      iconBg: Color(0xFFE8F4FB),
      title: 'Attendance Alert',
      subtitle: 'You was marked absent on Section 2',
      badge: 'Absent',
      badgeColor: Color(0xFFE53935),
    ),
  ]),
];

const _txGroups = [
  TxGroup(label: 'Today', items: [
    TxItem(
      icon: Icons.school_outlined,
      iconBg: Color(0xFFE8F4FB),
      title: 'Tuition Fee',
      subtitle: 'Ref ID : 80924-018416',
      amount: '650.00 USD',
      amountColor: Color(0xFFE53935),
    ),
    TxItem(
      icon: Icons.attach_money,
      iconBg: Color(0xFFE8F8F1),
      title: 'Top Up',
      subtitle: 'Top up via ABA KHQR',
      amount: '2,000 KHR',
      amountColor: Color(0xFF27AE60),
    ),
    TxItem(
      icon: Icons.school_outlined,
      iconBg: Color(0xFFE8F4FB),
      title: 'Tuition Fee',
      subtitle: 'Ref ID : 80924-018416',
      amount: '700.00 USD',
      amountColor: Color(0xFFE53935),
    ),
    TxItem(
      icon: Icons.attach_money,
      iconBg: Color(0xFFE8F8F1),
      title: 'Pay for Parking',
      subtitle: 'Charged via Student Card',
      amount: '1,000 KHR',
      amountColor: Color(0xFFE53935),
    ),
  ]),
  TxGroup(label: 'August 01, 2025', items: [
    TxItem(
      icon: Icons.attach_money,
      iconBg: Color(0xFFE8F8F1),
      title: 'Top Up',
      subtitle: 'Top up via ABA KHQR',
      amount: '2,000 KHR',
      amountColor: Color(0xFF27AE60),
    ),
    TxItem(
      icon: Icons.attach_money,
      iconBg: Color(0xFFE8F8F1),
      title: 'Pay for Parking',
      subtitle: 'Charged via Student Card',
      amount: '1,000 KHR',
      amountColor: Color(0xFFE53935),
    ),
  ]),
  TxGroup(label: 'August 25, 2025', items: [
    TxItem(
      icon: Icons.attach_money,
      iconBg: Color(0xFFE8F8F1),
      title: 'Top Up',
      subtitle: 'Top up via ABA KHQR',
      amount: '10,00 KHR',
      amountColor: Color(0xFF27AE60),
    ),
    TxItem(
      icon: Icons.attach_money,
      iconBg: Color(0xFFE8F8F1),
      title: 'Pay for Parking',
      subtitle: 'Charged via Student Card',
      amount: '1,000 KHR',
      amountColor: Color(0xFFE53935),
    ),
  ]),
];

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _tab = 0; // 0 = My Alert, 1 = Transactions

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2D9DA8),
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Notification',
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // ── Toggle Tabs ──
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _TabBtn(label: 'My Alert', selected: _tab == 0, onTap: () => setState(() => _tab = 0)),
                  _TabBtn(label: 'Transactions', selected: _tab == 1, onTap: () => setState(() => _tab = 1)),
                ],
              ),
            ),
          ),

          // ── Content ──
          Expanded(
            child: _tab == 0 ? _AlertList() : _TransactionList(),
          ),
        ],
      ),
    );
  }
}

class _TabBtn extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabBtn({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2D9DA8) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : const Color(0xFF2D9DA8),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// My Alert List
// ─────────────────────────────────────────────
class _AlertList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: _alertGroups.length,
      itemBuilder: (_, gi) {
        final group = _alertGroups[gi];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(group.label,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey)),
            ),
            ...group.items.map((item) => _AlertTile(item: item)),
          ],
        );
      },
    );
  }
}

class _AlertTile extends StatelessWidget {
  final AlertItem item;
  const _AlertTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: item.iconBg),
            child: Icon(item.icon, size: 20, color: const Color(0xFF2D9DA8)),
          ),
          const SizedBox(width: 12),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
                const SizedBox(height: 3),
                Text(item.subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Badge or green dot
          if (item.badge != null)
            Text(item.badge!,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: item.badgeColor))
          else if (item.hasGreenDot)
            Container(
              width: 10, height: 10,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF27AE60)),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Transactions List
// ─────────────────────────────────────────────
class _TransactionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: _txGroups.length,
      itemBuilder: (_, gi) {
        final group = _txGroups[gi];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(group.label,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey)),
            ),
            ...group.items.map((item) => _TxTile(item: item)),
          ],
        );
      },
    );
  }
}

class _TxTile extends StatelessWidget {
  final TxItem item;
  const _TxTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Icon circle
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, color: item.iconBg),
            child: Icon(item.icon, size: 20, color: const Color(0xFF2D9DA8)),
          ),
          const SizedBox(width: 12),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
                const SizedBox(height: 3),
                Text(item.subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(item.amount,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: item.amountColor)),
        ],
      ),
    );
  }
}