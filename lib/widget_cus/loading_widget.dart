import 'package:flutter/material.dart';


import '../constants/app_color.dart';

class LoadingService {
  static OverlayEntry? _overlay;
  static void show(BuildContext context, {String message = "Processing..."}) {
    if (_overlay != null) return;
    _overlay = OverlayEntry(
      builder: (context) => _PremiumLoadingWidget(message: message),
    );
    Overlay.of(context).insert(_overlay!);
  }
  static Future<void> showSuccess(
      BuildContext context, {
        String message = "",
      }) async {
    hide();
    _overlay = OverlayEntry(
      builder: (context) => _SuccessWidget(message: message),
    );
    Overlay.of(context).insert(_overlay!);

    await Future.delayed(const Duration(seconds: 0, milliseconds: 500));
    hide();
  }
  static void hide() {
    _overlay?.remove();
    _overlay = null;
  }
}
class _PremiumLoadingWidget extends StatefulWidget {
  final String message;

  const _PremiumLoadingWidget({required this.message});

  @override
  State<_PremiumLoadingWidget> createState() => _PremiumLoadingWidgetState();
}

class _PremiumLoadingWidgetState extends State<_PremiumLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.7),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                RotationTransition(
                  turns: _controller,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColor.lightGold.withValues(alpha: 0.2),
                        width: 2,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColor.backgroundColor,
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 70,
                  height: 70,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 10),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset("assets/images/logo.png"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              widget.message.toUpperCase(),
              style: const TextStyle(
                color: AppColor.white,
                fontSize: 14,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.0,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessWidget extends StatelessWidget {
  final String message;

  const _SuccessWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.8),
      child: Center(
        child: TweenAnimationBuilder(
          duration: const Duration(milliseconds: 600),
          tween: Tween<double>(begin: 0, end: 1),
          builder: (context, double value, child) {
            return Opacity(
              opacity: value,
              child: Transform.scale(scale: 0.8 + (0.2 * value), child: child),
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
