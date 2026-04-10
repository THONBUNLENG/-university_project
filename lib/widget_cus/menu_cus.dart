import 'package:flutter/material.dart';

class SubjectCard extends StatelessWidget {
  final String title;
  final String assetPath;

  const SubjectCard({super.key, required this.title, required this.assetPath});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          // The White Box
          Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? Colors.white10 : Colors.grey.shade200,
                width: 1,
              ),
            ),
            child: Center(
              child: Image.asset(
                assetPath,
                width: 50,
                height: 50,
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Title below the box
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white70 : Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}