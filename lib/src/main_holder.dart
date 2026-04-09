import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/loing_screen.dart';
import '../constants/app_color.dart';
import '../constants/string_extension.dart';
import 'auth/auth_service.dart';
import 'home_page/home_screen.dart';
import 'home_page/loing_screen/profile_screen.dart';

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

  void _onAuthChanged() {
    _checkLoginStatus();
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  List<Widget> get _pages => [
    const HomeScreen(),
    const Center(child: Text("More")),
    _isLoggedIn
        ? ProfileScreen(onLogout: _onAuthChanged)
        : LoginPage(onLoginSuccess: _onAuthChanged),
  ];

  @override
  Widget build(BuildContext context) {
    if (_loadingLoginStatus) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 64,
        width: 64,
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: FloatingActionButton(
          backgroundColor: AppColor.buttonColor,
          elevation: 2,
          shape: const CircleBorder(
            side: BorderSide(color: Colors.white, width: 1.5),
          ),
          onPressed: () => _onNavTap(2),
          child: const Icon(Icons.person_rounded, color: Colors.white, size: 30),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, "home".tr, Icons.home_rounded),
            const SizedBox(width: 80),
            _buildNavItem(1, "more".tr, Icons.grid_view_rounded),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String label, IconData icon) {
    bool isActive = _selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => _onNavTap(index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isActive ? AppColor.buttonColor : AppColor.textColor),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColor.buttonColor : AppColor.textColor,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}