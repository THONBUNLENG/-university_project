
import 'package:flutter/material.dart';

import '../../../constants/app_color.dart';

class AnnouncementHorizontalCard extends StatelessWidget {
  final String title;
  final bool isImportant;
  final String imageUrl;
  final Color cardColor;
  final Color textColor;

  const AnnouncementHorizontalCard({
    super.key,
    required this.title,
    required this.isImportant,
    required this.imageUrl,
    required this.cardColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: isImportant
            ? Border.all(
          color: AppColor.lightGold.withValues(alpha: 0.5),
          width: 1.5,
        )
            : Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: imageUrl.isNotEmpty
                ? Image.network(
              imageUrl,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => _buildPlaceholder(),
            )
                : _buildPlaceholder(),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isImportant)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      'IMPORTANT',
                      style: TextStyle(
                        color: AppColor.lightGold,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 70,
      height: 70,
      color: Colors.white.withValues(alpha: 0.1),
      child: const Icon(Icons.campaign, color: AppColor.lightGold),
    );
  }
}