import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:shimmer/shimmer.dart';

import '../../constants/app_color.dart';
import '../../widget_cus/text_widget.dart';
import 'categories/categories_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        toolbarHeight: 85,
        elevation: 0,
        backgroundColor: AppColor.buttonColor,
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 50,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.school, color: Colors.white, size: 40),
            ),
            const SizedBox(width: 12),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget(
                  'សាកលវិទ្យាល័យ ប៊ែលធី អន្ដរជាតិ',
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,

                  letterSpacing: 0.5,
                ),
                const SizedBox(height: 2),
                TextWidget(
                  'BELTEI INTERNATIONAL UNIVERSITY',
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Colors.white.withValues(alpha: 0.8),
                  letterSpacing: 1.2,
                ),
                const SizedBox(height: 2),
                TextWidget(
                  '贝     尔    泰    国     际     大    学',
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withValues(alpha: 0.8),

                  letterSpacing: 2.0,
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            CarouselSlider(
              options: CarouselOptions(
                height: 220.0,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.9,
                aspectRatio: 16 / 9,
                autoPlayCurve: Curves.fastOutSlowIn,
                enableInfiniteScroll: true,
                autoPlayInterval: const Duration(seconds: 4),
              ),
              items: imgList.map((item) {
                return Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: CachedNetworkImage(
                      imageUrl: item,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(color: Colors.white),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[200],
                        child: const Icon(
                          Icons.broken_image,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            Container(
              height: 45,
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: AppColor.primaryColor.withValues(alpha: 0.1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 15),
                  const Icon(Icons.campaign, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Marquee(
                      text:
                          'Welcome to BELTEI INTERNATIONAL UNIVERSITY! សូមស្វាគមន៍មកកាន់សាកលវិទ្យាល័យ ប៊ែលធី អន្ដរជាតិ!',
                      style: TextStyle(
                        color: AppColor.textColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      blankSpace: 80.0,
                      velocity: 35.0,
                    ),
                  ),
                  const SizedBox(width: 15),
                ],
              ),
            ),

            const MenuScreen(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

final List<String> imgList = [
  'https://www.nju.edu.cn/en/images/yushui2026.jpg',
  'https://www.nju.edu.cn/en/images/6d95970ba90ef240e8ba670b124b8f40.jpg',
  'https://www.nju.edu.cn/en/images/e776fa8c33400963bd28f97e37172038.jpg',
  'https://www.nju.edu.cn/en/images/1718022136.jpg',
  'https://alumni.nju.edu.cn/_upload/article/images/5d/ea/a9e7e96d4df0bbfd54b738a27e1d/d77de075-900e-4e2f-af2c-1f548e456b26.jpg',
  'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/1a/67/a8/21/caption.jpg?w=1200&h=-1&s=1',
];
