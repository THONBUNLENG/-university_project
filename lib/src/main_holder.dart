import 'package:flutter/material.dart';
import 'package:school_app/src/home_page/loing_screen/loing_screen.dart';
import '../constants/app_color.dart';
import '../constants/string_extension.dart';
import 'auth/auth_service.dart';
import 'home_page/home_screen.dart';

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
    Center(child: Text("Menu")),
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
    if (_loadingLoginStatus) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(

      backgroundColor: Colors.grey.shade200,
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
          onPressed: () {
            if (_isLoggedIn) {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardPage()));
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            }
          },
          child: const Icon(
            Icons.person_rounded,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, "home".tr, Icons.home_rounded, AppColor.textColor),
            const SizedBox(width: 80),

            _buildNavItem(1, "more".tr, Icons.grid_view_rounded, AppColor.textColor),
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
              color: isActive ? AppColor.buttonColor : color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColor.buttonColor : color,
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