import 'package:flutter/material.dart';


import '../../../widget_cus/menu_cus.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menuItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return MenuCard(
            title: item['title'],
            assetPath: item['asset'],
            onTap: () => debugPrint('Clicked on ${item['title']}'),
          );
        },
      ),
    );
  }
}
final List<Map<String, dynamic>> menuItems = [
  {'title': 'news', 'asset': 'assets/icon/new.png'},
  {'title': 'contact', 'asset': 'assets/icon/contact.png'},
  {'title': 'tuition fee ', 'asset': 'assets/icon/tuition_fee.png'},
  {'title': 'social media', 'asset': 'assets/icon/social_media.png'},
  {'title': 'website', 'asset': 'assets/icon/website.png'},
  {'title': 'student dormitory', 'asset': 'assets/icon/dormitory.png'},
  {'title': 'location', 'asset': 'assets/icon/location.png'},
  {'title': 'Latest Event', 'asset': 'assets/icon/event.png'},
  {'title': 'day and time', 'asset': 'assets/icon/day.png'},
];