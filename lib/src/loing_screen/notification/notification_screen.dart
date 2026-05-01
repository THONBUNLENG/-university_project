import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}
class _NotificationScreenState extends State<NotificationScreen> {
  bool isMyAlert = true;
  final Color tealTheme = const Color(0xFF008996);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: tealTheme,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: TextWidget(
          "Notification",
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildTabButton("My Alert", isMyAlert, () {
                    setState(() => isMyAlert = true);
                  }),
                ),
                Expanded(
                  child: _buildTabButton("Transactions", !isMyAlert, () {
                    setState(() => isMyAlert = false);
                  }),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: isMyAlert ? _buildAlertList() : const TransactionList(),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildAlertList() {
    return ListView(
      key: const ValueKey("AlertList"),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildDateHeader("Today"),
        _buildNotificationCard(
          icon: Icons.school_outlined,
          title: "Attendance Alert",
          subtitle: "You was marked absent on Section 1",
          status: "Absent",
          statusColor: Colors.red,
        ),
        _buildNotificationCard(
          icon: Icons.school_outlined,
          title: "Attendance Alert",
          subtitle: "You was marked permission day",
          status: "Permission",
          statusColor: Colors.blue.shade300,
        ),
        const SizedBox(height: 10),
        _buildDateHeader("August 25, 2025"),
        _buildNotificationCard(
          icon: Icons.grid_view_rounded,
          title: "Heng Chhunlay",
          subtitle: "Your Lecturer assign you",
          isNew: true,
        ),
        _buildNotificationCard(
          icon: Icons.link_off_rounded,
          title: "My Group II",
          subtitle: "Pich left the group",
          isNew: true,
        ),
      ],
    );
  }

  Widget _buildTabButton(String title, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? tealTheme : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: TextWidget(
            title,
            color: isActive ? Colors.white : Colors.grey.shade600,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 5),
      child: TextWidget(
        date,
        color: Colors.grey.shade600,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildNotificationCard({
    required IconData icon,
    required String title,
    required String subtitle,
    String? status,
    Color? statusColor,
    bool isNew = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: tealTheme.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: tealTheme, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(title, fontWeight: FontWeight.bold, fontSize: 15),
                const SizedBox(height: 4),
                TextWidget(subtitle, color: Colors.grey, fontSize: 12),
              ],
            ),
          ),
          if (status != null)
            TextWidget(
              status,
              color: statusColor,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            )
          else if (isNew)
            const CircleAvatar(radius: 4, backgroundColor: Colors.green),
        ],
      ),
    );
  }
}
class TransactionList extends StatelessWidget {
  const TransactionList({super.key});

  @override
  Widget build(BuildContext context) {
    const Color tealTheme = Color(0xFF008996);

    return ListView(
      key: const ValueKey("TransList"),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        _buildSectionHeader("Today"),
        _buildTransactionCard(
          icon: Icons.school_outlined,
          title: "Tuition Fee",
          subtitle: "Ref ID : B0924-016416",
          amount: "650.00 USD",
          isExpense: true,
          themeColor: tealTheme,
        ),
        _buildTransactionCard(
          icon: Icons.monetization_on_outlined,
          title: "Top Up",
          subtitle: "Top up via ABA KHQR",
          amount: "2,000 KHR",
          isExpense: false,
          themeColor: tealTheme,
        ),
        const SizedBox(height: 10),
        _buildSectionHeader("August 01, 2025"),
        _buildTransactionCard(
          icon: Icons.monetization_on_outlined,
          title: "Pay for Parking",
          subtitle: "Charged via Student Card",
          amount: "1,000 KHR",
          isExpense: true,
          themeColor: tealTheme,
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 5),
      child: TextWidget(
        date,
        color: Colors.grey.shade600,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildTransactionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required bool isExpense,
    required Color themeColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: themeColor.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: themeColor, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(title, fontWeight: FontWeight.bold, fontSize: 15),
                const SizedBox(height: 2),
                TextWidget(subtitle, color: Colors.grey.shade400, fontSize: 11),
              ],
            ),
          ),
          TextWidget(
            amount,
            color: isExpense ? Colors.redAccent : Colors.green.shade600,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ],
      ),
    );
  }
}
