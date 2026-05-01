import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../../constants/string_extension.dart';

class BrandGradient {
  static const luxury = LinearGradient(
    colors: [Color(0xFF00737E), Color(0xFF008996)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class RequestSubmittedScreen extends StatelessWidget {
  const RequestSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color tealTheme = isDark
        ? const Color(0xFF00737E)
        : const Color(0xFF008996);
    final Color surfaceColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        backgroundColor: tealTheme,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        title: TextWidget(
          "Success".tr,
            color: Colors.white,
            fontWeight: FontWeight.bold
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: surfaceColor,
                  border: Border.all(
                    color: tealTheme.withValues(alpha: 0.5),
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: tealTheme.withValues(alpha:isDark ? 0.2 : 0.1),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.check_circle_rounded,
                    color: tealTheme,
                    size: 85,
                  ),
                ),
              ),

              const SizedBox(height: 35),
              TextWidget(
                'Submitted to school'.tr,
                textAlign: TextAlign.center,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : tealTheme,
                letterSpacing: 0.5,
              ),

              const SizedBox(height: 15),

              TextWidget(
                'Your leave request has been successfully submitted and is awaiting approval from the school office.'
                    .tr,
                textAlign: TextAlign.center,
                fontSize: 16,
                color: isDark ? Colors.white70 : Colors.grey[700],
                letterSpacing: 0.5,
              ),

              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tealTheme,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: TextWidget(
                    'Back to Home'.tr,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: TextWidget(
                  "View Request Status".tr,
                  color: tealTheme,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
