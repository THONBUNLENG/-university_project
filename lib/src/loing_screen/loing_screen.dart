import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../widget_cus/text_widget.dart';
import '../auth/auth_service.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback? onLoginSuccess;

  const LoginScreen({super.key, this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isObscure = true;
  String _selectedRole = 'student';
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color scaffoldBg = isDark ? const Color(0xFF121212) : Colors.white;
    final Color primaryTeal = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);
    final Color inputFieldBg = isDark
        ? const Color(0xFF1E1E1E)
        : const Color(0xFFF5F7F9);
    final Color mainTextColor = isDark ? Colors.white : Colors.black;
    final Color subTextColor = isDark ? Colors.white70 : Colors.grey.shade600;
    return Scaffold(
      backgroundColor: scaffoldBg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.4,
              width: double.infinity,
              decoration: BoxDecoration(color: primaryTeal),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  Image.asset('assets/images/logo.png', height: 120),
                  const SizedBox(height: 15),
                  TextWidget(
                    "សាកលវិទ្យាល័យ ប៊ែលធី អន្តរជាតិ",
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  TextWidget(
                    "BELTEI INTERNATIONAL UNIVERSITY",
                    color: Colors.white,
                    fontSize: 14,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30.0,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget(
                    "Login",
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: mainTextColor,
                  ),
                  const SizedBox(height: 8),
                  TextWidget(
                    "Please choose your role to login.",
                    color: subTextColor,
                    fontSize: 14,
                  ),
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      _buildRoleRadio(
                        "I'm a Student",
                        'student',
                        primaryTeal,
                        isDark,
                      ),
                      const SizedBox(width: 20),
                      _buildRoleRadio(
                        "I'm a Lecturer",
                        'lecturer',
                        primaryTeal,
                        isDark,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  _buildTextField(
                    controller: _idController,
                    hintText: _selectedRole == 'lecturer'
                        ? "Lecturer ID *"
                        : "Student ID *",
                    icon: Icons.person,
                    bgColor: inputFieldBg,
                    primaryColor: primaryTeal,
                    isDark: isDark,
                  ),

                  const SizedBox(height: 15),
                  _buildTextField(
                    controller: _passwordController,
                    hintText: "Password *",
                    icon: Icons.lock,
                    isPassword: true,
                    isObscure: _isObscure,
                    bgColor: inputFieldBg,
                    primaryColor: primaryTeal,
                    isDark: isDark,
                    onToggleObscure: () {
                      setState(() => _isObscure = !_isObscure);
                    },
                  ),
                  const SizedBox(height: 35),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryTeal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : TextWidget(
                              "Login",
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleRadio(
    String title,
    String value,
    Color activeColor,
    bool isDark,
  ) {
    bool isSelected = _selectedRole == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedRole = value),
      child: Row(
        children: [
          Container(
            height: 22,
            width: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? activeColor
                    : (isDark ? Colors.white24 : Colors.grey.shade400),
                width: 2,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      height: 12,
                      width: 12,
                      decoration: BoxDecoration(
                        color: activeColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 10),
          TextWidget(
            title,
            color: isSelected
                ? (isDark ? Colors.white : Colors.black)
                : (isDark ? Colors.white54 : Colors.grey.shade600),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required Color bgColor,
    required Color primaryColor,
    required bool isDark,
    bool isPassword = false,
    bool isObscure = false,
    VoidCallback? onToggleObscure,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: isDark ? Border.all(color: Colors.white10) : null,
      ),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        style: TextStyle(color: isDark ? Colors.white : Colors.black),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: isDark ? Colors.white38 : Colors.grey.shade500,
            fontSize: 15,
          ),
          prefixIcon: Icon(icon, color: primaryColor, size: 22),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    isObscure ? Icons.visibility_off : Icons.visibility,
                    color: isDark ? Colors.white38 : Colors.grey.shade400,
                    size: 20,
                  ),
                  onPressed: onToggleObscure,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  void _login() async {
    if (_idController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar( SnackBar(content: TextWidget('Please enter your ID!')));
      return;
    }
    setState(() => _isLoading = true);
    await AuthService.saveLoginData(
      username: "Mon Phanith",
      phone: "012999888",
      token: "dummy_token_for_demo",
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userRole', _selectedRole);
    await prefs.setString('userID', _idController.text);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);
    widget.onLoginSuccess?.call();
  }
}
