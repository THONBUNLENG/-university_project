import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';


import '../../constants/app_color.dart';

class LifeItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  const LifeItem({
    super.key,
    required this.imagePath,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      splashColor: AppColor.mutedRed.withValues(alpha: 0.1),
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColor.primaryColor.withValues(alpha: 0.15)
                  : AppColor.primaryColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColor.mutedRed.withValues(
                    alpha: isDark ? 0.1 : 0.05),
                width: 1,
              ),
            ),
            child: Image.asset(
              imagePath,
              width: 40,
              height: 40,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.image_not_supported_outlined,
                  size: 40,
                  color: isDark ? Colors.white24 : Colors.black26,
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          TextWidget(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : Colors.black87,
            letterSpacing: 0.3,
          ),
        ],
      ),
    );
  }
}