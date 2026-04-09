import 'package:flutter/material.dart';

void ChangePassword(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (context) => Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Change Password', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Divider(),
          _buildPasswordField('Old Password'),
          _buildPasswordField('New Password'),
          _buildPasswordField('Confirm Password'),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: Text('Close'))),
              SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4A949C)),
                    onPressed: () {},
                    child: Text('Save')
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
}

Widget _buildPasswordField(String label) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 8),
    child: TextField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(Icons.lock_outline),
        suffixIcon: Icon(Icons.visibility_off_outlined),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    ),
  );
}