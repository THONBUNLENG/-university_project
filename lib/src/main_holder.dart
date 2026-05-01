import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import '../constants/app_color.dart';
import '../constants/string_extension.dart';
import 'auth/auth_service.dart';
import 'home_page/home_screen.dart';
import 'loing_screen/loing_screen.dart';
import 'loing_screen/profile_stu_lecturer_screen.dart';
import 'more/more_screen.dart';

class MainHolder extends StatefulWidget {
  const MainHolder({super.key});

  @override
  State<MainHolder> createState() => _MainHolderState();
}

class _MainHolderState extends State<MainHolder> {
  int _selectedIndex = 0;
  bool _isLoggedIn = false;
  bool _loadingLoginStatus = true;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final status = await AuthService.isLoggedIn();
    if (!mounted) return;
    setState(() {
      _isLoggedIn = status;
      _loadingLoginStatus = false;
    });
  }

  List<Widget> _buildScreens() {
    return [
      HomeScreen(onRefreshAuth: _checkLoginStatus),

      const MenuScreen(),

      _isLoggedIn
          ? ProfileStudentLecturerScreen(
              onLogout: _checkLoginStatus,
              onRefreshAuth: _checkLoginStatus,
            )
          : LoginScreen(onLoginSuccess: _checkLoginStatus),
    ];
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingLoginStatus) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color surfaceColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color navTextColor = isDark ? Colors.white70 : AppColor.textColor;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FA),
      body: IndexedStack(index: _selectedIndex, children: _buildScreens()),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 64,
        width: 64,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF121212) : Colors.white,
          shape: BoxShape.circle,
        ),
        child: FloatingActionButton(
          backgroundColor: AppColor.buttonColor,
          elevation: 2,
          shape: CircleBorder(
            side: BorderSide(
              color: isDark ? const Color(0xFF121212) : Colors.white,
              width: 1.5,
            ),
          ),
          onPressed: () => _onNavTap(2),
          child: const Icon(
            Icons.person_rounded,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: surfaceColor,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, "home".tr, Icons.home_rounded, navTextColor),
            const SizedBox(width: 80),
            _buildNavItem(1, "more".tr, Icons.grid_view_rounded, navTextColor),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    String label,
    IconData icon,
    Color defaultColor,
  ) {
    bool isActive = _selectedIndex == index;
    Color activeColor = AppColor.buttonColor;

    return Expanded(
      child: InkWell(
        onTap: () => _onNavTap(index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isActive ? activeColor : defaultColor),
            const SizedBox(height: 4),
            TextWidget(
              label,
              color: isActive ? activeColor : defaultColor,
              fontSize: 10,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}
