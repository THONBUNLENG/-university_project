import 'package:flutter/material.dart';


import '../constants/app_color.dart';
import '../constants/string_extension.dart';
import 'auth/auth_service.dart';
import 'home_page/home_screen.dart';
import 'home_page/loing_screen/loing_screen.dart';
import 'home_page/loing_screen/profile_screen.dart';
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

  final List<Widget> _pages = const [
    HomeScreen(),
    SizedBox.shrink(),
    MenuScreen(),
  ];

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color navBarColor = isDark ? AppColor.surfaceColor : Colors.white;
    final Color subTextColor = isDark ? Colors.white60 : Colors.black54;
    final Color scaffoldBgColor = isDark
        ? const Color(0xFF0F1115)
        : const Color(0xFFFBFBFB);
    if (_loadingLoginStatus) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: scaffoldBgColor,
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 64,
        width: 64,
        padding: const EdgeInsets.all(4),
        child: FloatingActionButton(
          backgroundColor: navBarColor,
          elevation: 2,
          shape: const CircleBorder(
            side: BorderSide(color: Colors.white, width: 1.5),
          ),
          onPressed: () {
            if (_isLoggedIn) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen ()),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage ()),
              ).then((_) => _checkLoginStatus());
            }
          },
          child: Icon(
            Icons.person_rounded,
            color: _isLoggedIn ? AppColor.accentGold : subTextColor,
            size: 30,
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: navBarColor,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, "HOME".tr, Icons.home_rounded, subTextColor),
            const SizedBox(width: 80),
            _buildNavItem(2, "MORE".tr, Icons.grid_view_rounded, subTextColor),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String label, IconData icon, Color color) {
    bool isActive = _selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedIndex = index),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColor.accentGold : color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColor.accentGold : color,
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
