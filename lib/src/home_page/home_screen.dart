import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:marquee/marquee.dart';
import 'package:shimmer/shimmer.dart';

import '../../constants/app_color.dart';
import '../../constants/string_extension.dart';
import '../../setting/announcement/announcement_horizontal.dart';
import '../../widget_cus/text_widget.dart';
import 'campus_life/admission/admission_screen.dart';
import 'campus_life/day_time/day_time_screen.dart';
import 'campus_life/main_degree/main_degree_screen.dart';
import 'campus_life/news/new_screen.dart';
import 'life_item.dart';
import 'list_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  Future<void> _fetchNews() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color textColor = isDark ? Colors.white : Colors.black87;
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: RefreshIndicator(
        color: AppColor.accentGold,
        onRefresh: _fetchNews,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            _buildSliverAppBar(isDark),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: CarouselSlider(
                      options: CarouselOptions(
                        height: 240.0,
                        autoPlay: true,
                        viewportFraction: 0.92,
                        enlargeCenterPage: true,
                        autoPlayInterval: const Duration(seconds: 5),
                      ),
                      items: imgList.map((item) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: CachedNetworkImage(
                              imageUrl: item,
                              width: double.infinity,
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
                  ),
                  Container(
                    height: 40,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColor.surfaceColor.withValues(alpha: 0.5)
                          : AppColor.primaryColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isDark
                            ? AppColor.lightGold.withValues(alpha: 0.2)
                            : AppColor.primaryColor.withValues(alpha: 0.1),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.2 : 0.03,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 12),
                        Lottie.asset(
                          'assets/lottie/aI_logo_foriday.json',
                          width: 60,
                          height: 60,
                          fit: BoxFit.contain,
                          repeat: true,
                          animate: true,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Marquee(
                            text: 'Welcome to BELTEL UNIVERSITY!  欢迎来到 贝尔泰国际大学！',
                            style: TextStyle(
                              color: isDark
                                  ? AppColor.lightGold
                                  : AppColor.primaryColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                            blankSpace: 100.0,
                            velocity: 35.0,
                            pauseAfterRound: const Duration(seconds: 2),
                            startPadding: 10.0,
                            accelerationDuration: const Duration(seconds: 1),
                            accelerationCurve: Curves.linear,
                          ),
                        ),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                  _section("Campus Life", textColor),
                  _campusLife(context, isDark),
                  _section("Quick Access", textColor),
                  _quickAccess(textColor),
                  _section("Announcements", textColor),
                  _announcements(context, cardColor, textColor),
                  _section("News Updates", textColor),
                ],
              ),
            ),
            _isLoading
                ? _buildSliverShimmer(isDark)
                : _buildSliverNewsList(newsList, cardColor, textColor),
            const SliverToBoxAdapter(child: SizedBox(height: 50)),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(bool isDark) {
    return SliverAppBar(
      toolbarHeight: 85,
      pinned: true,
      elevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(gradient: BrandGradient.luxury),
      ),
      backgroundColor: Colors.transparent,
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 50,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.school, color: AppColor.lightGold, size: 40),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                'សាកលវិទ្យាល័យ ប៊ែលធី អន្ដរជាតិ',
                fontSize: 15,
                color: AppColor.lightGold,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 1),
              TextWidget(
                'BELTEI INTERNATIONAL UNIVERSITY',
                fontSize: 9,
                fontWeight: FontWeight.w900,
                color: AppColor.lightGold.withValues(alpha: 0.9),
                letterSpacing: 1.0,
              ),
              const SizedBox(height: 1),
              TextWidget(
                '贝     尔     泰     国     际     大     学',
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: AppColor.lightGold.withValues(alpha: 0.9),
                letterSpacing: 1.5,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _section(String title, Color color, {bool hasError = false}) =>
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 25, 20, 12),
        child: Row(
          children: [
            if (hasError)
              const Padding(
                padding: EdgeInsets.only(right: 8.0),
                child: Icon(Icons.error_outline, color: Colors.red, size: 20),
              ),
            Expanded(
              child: Text(
                title.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: hasError ? Colors.red : color,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      );

  Widget _campusLife(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: LifeItem(
              imagePath: "assets/icon/new.png",
              label: "news".tr,
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NewsScreen()),
                );
              },
            ),
          ),
          Expanded(
            child: LifeItem(
              imagePath: "assets/icon/degree.png",
              label: "main_degree".tr,
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UniversityProgramsScreen(),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: LifeItem(
              imagePath: "assets/icon/admission.png",
              label: "admission".tr,
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AdmissionScreen()),
                );
              },
            ),
          ),
          Expanded(
            child: LifeItem(
              imagePath: "assets/icon/day.png",
              label: "day_and_time".tr,
              isDark: isDark,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DayTimeScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickAccess(Color textColor) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemCount: itemsList.length,
      itemBuilder: (context, i) {
        final item = itemsList[i];
        final String label = item['label']?.toString() ?? '';
        final String imagePath = item['image']?.toString() ?? '';
        final bool isLottie = imagePath.toLowerCase().endsWith('.json');

        return GestureDetector(
          onTap: () {
            final dynamic page = item['page'];
            if (page != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    if (page is Widget Function(BuildContext)) {
                      return page(context);
                    }
                    return page as Widget;
                  },
                ),
              );
            }
          },
          child: Column(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: textColor.withValues(alpha: 0.08),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: isLottie
                      ? Lottie.asset(
                          imagePath,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image, size: 20),
                        )
                      : Image.asset(
                          imagePath,
                          width: 28,
                          height: 28,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.category_outlined,
                            size: 20,
                            color: textColor.withValues(alpha: 0.5),
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label.tr,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: textColor,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _announcements(
    BuildContext context,
    Color cardColor,
    Color textColor,
  ) {
    if (announcementData.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 115,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        physics: const BouncingScrollPhysics(),
        itemCount: announcementData.length,
        itemBuilder: (context, index) {
          final item = announcementData[index];
          return GestureDetector(
            onTap: () {},
            child: Container(
              width: 280,
              margin: const EdgeInsets.only(right: 12),
              child: AnnouncementHorizontalCard(
                title: (item['text'] ?? 'No Title').toString().tr,
                isImportant: item['important'] ?? false,
                imageUrl: item['image'] ?? '',
                cardColor: cardColor,
                textColor: textColor,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSliverNewsList(
    List<News> list,
    Color cardColor,
    Color textColor,
  ) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 260,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: list.length,
          itemBuilder: (context, index) => Container(
            width: 280,
            margin: const EdgeInsets.only(right: 15),
            child: Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                    child: Image.network(
                      list[index].image,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          list[index].category.tr,
                          style: const TextStyle(
                            color: AppColor.primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                        Text(
                          list[index].title.tr,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSliverShimmer(bool isDark) {
    return SliverToBoxAdapter(
      child: Shimmer.fromColors(
        baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
        highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
        child: Container(
          height: 200,
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
