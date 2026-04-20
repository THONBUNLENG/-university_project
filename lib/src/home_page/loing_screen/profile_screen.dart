import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/lecturer_profile_content.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/edit_drofile/edit_profile_screen.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/notification.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/payment/payment_student.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student/wallet/pin_entry_screen.dart';
import 'package:school_app/src/home_page/loing_screen/studen_lecturer/student_profile_content.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback? onLogout;

  const ProfileScreen({super.key, this.onLogout});

  Future<Map<String, String>> _getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'id': prefs.getString('userID') ?? 'N/A',
      'role': prefs.getString('userRole') ?? 'student',
    };
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, String>>(
      future: _getUserData(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final userData = snapshot.data!;
        final String userRole = userData['role']!;
        final bool isStudent = userRole.toLowerCase() == 'student';
        final Color roleColor = isStudent ? Colors.blue : Colors.green;

        return Scaffold(
          backgroundColor: Colors.grey.shade100,
          body: SingleChildScrollView(
            child: Column(
              children: [
                // --- Header ---
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isStudent
                          ? [const Color(0xFF1565C0), const Color(0xFF42A5F5)]
                          : [Colors.green.shade700, Colors.green.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(25),
                      bottomRight: Radius.circular(25),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                // រូបភាព Profile
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    isStudent ? Icons.person : Icons.assignment_ind,
                                    size: 30,
                                    color: roleColor,
                                  ),
                                ),
                                const SizedBox(width: 15),

                                // ឈ្មោះអ្នកប្រើប្រាស់
                                Expanded(
                                  child: TextWidget(
                                    "ឈ្មោះអ្នកប្រើប្រាស់",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                if (isStudent)
                                  IconButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=> NotificationScreen()));
                                    },
                                    icon: const Icon(
                                      Icons.notification_add,
                                      color: Colors.white,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              if (isStudent) ...[
                                _profile(
                                  icon: Icons.payment,
                                  onTap: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentScreen()));
                                  },
                                  label: 'Payment ID',
                                ),
                                _profile(
                                  icon: Icons.account_balance_wallet,
                                  onTap: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => const PinEntryScreen()));
                                  },
                                  label: 'Wallet ID',
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 15,)
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      if (isStudent)
                         StudentProfileContent(roleColor: roleColor)
                      else
                         LecturerProfileContent(roleColor: roleColor),

                      const SizedBox(height: 24),

                      const SizedBox(height: 12),
                      const Text(
                        "Settings",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),

                      _settingTile(icon: Icons.edit_rounded, label: "Edit Profile", color: roleColor, onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>EditProfileScreen()));
                      }),
                      _settingTile(icon: Icons.lock_rounded, label: "Change Password", color: Colors.amber, onTap: () {}),

                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: () => _showLogoutDialog(context),
                          icon: const Icon(Icons.logout, color: Colors.white),
                          label: const Text(
                            "Logout",
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Logout"),
        content: const Text("តើអ្នកប្រាកដជាចង់ចាកចេញមែនទេ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("បោះបង់"),
          ),
          ElevatedButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              if (ctx.mounted) Navigator.pop(ctx);
              onLogout?.call();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("ចាកចេញ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _settingTile({required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 22),
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ),
    );
  }
  Widget _profile({IconData? icon, required String label,VoidCallback ? onTap,}) {
    if (icon == null) return const SizedBox.shrink();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8), // ថែម padding ឆ្វេងស្តាំឱ្យសមសួន
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // ឱ្យ Container រួមតូចតាមទំហំអក្សរ
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}