import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_color.dart';
import '../widget_cus/text_widget.dart';
import 'main_holder.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed && mounted) {
        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, _, _) => const UniversityIdentityScreen(),
            transitionsBuilder: (_, anim, _, child) =>
                FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextWidget(
                  'BELTEL IU APP',
                  color: AppColor.lightGold,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 6,
                ),

                const SizedBox(height: 15),

                Container(
                  height: 2,
                  width: 60,
                  decoration: BoxDecoration(
                    gradient: BrandGradient.luxury,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 20),

                TextWidget(
                  "CONNECTED CAMPUS",
                  color: Colors.white24,
                  fontSize: 9,
                  letterSpacing: 3,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UniversityIdentityScreen extends StatefulWidget {
  const UniversityIdentityScreen({super.key});
  @override
  State<UniversityIdentityScreen> createState() =>
      _UniversityIdentityScreenState();
}
class _UniversityIdentityScreenState extends State<UniversityIdentityScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _animateAndCheckLogin();
  }
  Future<void> _animateAndCheckLogin() async {
    await _controller.forward();

    final prefs = await SharedPreferences.getInstance();
    final bool hasLoggedInBefore = prefs.getBool('isLoggedIn') ?? false;

    if (hasLoggedInBefore) {
      _navigateTo(const MainHolder());
    } else {
      _navigateTo(const MainHolder());
    }
  }
  void _navigateTo(Widget screen) {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, anim, secAnim) => screen,
        transitionsBuilder: (context, anim, secAnim, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: Image.asset('assets/images/logo.png', height: 160),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              TextWidget(
                'សាកលវិទ្យាល័យ ប៊ែលធី អន្ដរជាតិ',
                fontSize: 20,
                color: AppColor.lightGold,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 1),
              TextWidget(
                'BELTEI INTERNATIONAL UNIVERSITY',
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: AppColor.lightGold.withValues(alpha: 0.9),
                letterSpacing: 1.0,
              ),
              const SizedBox(height: 1),
              TextWidget(
                '贝     尔     泰     国     际     大     学',
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColor.lightGold.withValues(alpha: 0.9),
                letterSpacing: 1.5,
              ),
              const SizedBox(height: 50),
              const SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColor.lightGold),
                  strokeWidth: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
