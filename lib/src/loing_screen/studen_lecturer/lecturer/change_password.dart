import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

Future<void> changePassword(BuildContext context) async {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final Color modalBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;
  final Color primaryTeal = isDark
      ? const Color(0xFF00737E)
      : const Color(0xFF4A949C);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: modalBg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextWidget(
            'Change Password',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
          const Divider(),
          _buildPasswordField(context, 'Old Password'),
          _buildPasswordField(context, 'New Password'),
          _buildPasswordField(context, 'Confirm Password'),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: isDark ? Colors.white24 : Colors.grey,
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: TextWidget(
                    'Close',
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryTeal,
                    elevation: 0,
                  ),
                  onPressed: () {},
                  child: TextWidget('Save', color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildPasswordField(BuildContext context, String label) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: TextField(
      obscureText: true,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDark ? Colors.white60 : Colors.black54),
        prefixIcon: Icon(
          Icons.lock_outline,
          color: isDark ? Colors.white60 : Colors.black45,
        ),
        suffixIcon: Icon(
          Icons.visibility_off_outlined,
          color: isDark ? Colors.white60 : Colors.black45,
        ),
        filled: true,
        fillColor: isDark ? Colors.black26 : Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
