import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';
import '../../../../model/model_news.dart';
import 'news_detail_screen.dart';
import 'news_service.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<News>> _newsFuture;

  @override
  void initState() {
    super.initState();
    _newsFuture = NewsService().fetchNews();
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

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: BrandGradient.luxury),
          ),
          iconTheme: const IconThemeData(color: AppColor.lightGold),
          elevation: 0,
          title: Text(
            'NEWS'.tr,
            style: TextStyle(
              color: AppColor.lightGold,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              letterSpacing: 1.2,
            ),
          ),
          centerTitle: true,
        ),
        body: Column(
          children: [
            const SizedBox(height: 15),
            const NewsHeaderSection(),
            const SizedBox(height: 5),
            Expanded(
              child: FutureBuilder<List<News>>(
                future: _newsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColor.accentGold,
                      ),
                    );
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return const Center(child: Text("Error loading news"));
                  }

                  final allNews = snapshot.data!;

                  return TabBarView(
                    children: [
                      _buildListView(
                        allNews,
                        cardColor,
                        textColor,
                        'ALL',
                        isDark,
                      ),
                      _buildListView(
                        allNews,
                        cardColor,
                        textColor,
                        'Daily News',
                        isDark,
                      ),
                      _buildListView(
                        allNews,
                        cardColor,
                        textColor,
                        'Announcement',
                        isDark,
                      ),
                      _buildListView(
                        allNews,
                        cardColor,
                        textColor,
                        'Videos',
                        isDark,
                      ),
                    ],
                  );
                },
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: BrandGradient.luxury,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: TabBar(
                  indicatorColor: AppColor.lightGold,
                  indicatorWeight: 4,
                  labelColor: AppColor.lightGold,
                  unselectedLabelColor: Colors.white60,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                  tabs: [
                    Tab(
                      text: 'ALL'.tr,
                      icon: const Icon(Icons.grid_view_rounded, size: 20),
                    ),
                    Tab(
                      text: 'DAILY'.tr,
                      icon: const Icon(Icons.newspaper_rounded, size: 20),
                    ),
                    Tab(
                      text: 'INFO'.tr,
                      icon: const Icon(Icons.campaign_rounded, size: 20),
                    ),
                    Tab(
                      text: 'VIDEOS'.tr,
                      icon: const Icon(
                        Icons.play_circle_fill_rounded,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(
    List<News> data,
    Color cardBg,
    Color txtCol,
    String category,
    bool isDark,
  ) {
    final filtered = category == 'ALL'
        ? data
        : data.where((item) => item.category == category).toList();

    if (filtered.isEmpty) {
      return const Center(
        child: Text(
          "No news in this category",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      separatorBuilder: (_, _) => const SizedBox(height: 15),
      itemBuilder: (context, index) {
        final item = filtered[index];
        return Container(
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColor.glassBorder.withValues(alpha: 0.1),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => NewsDetailScreen(newsItem: item),
              ),
            ),
            child: _buildNewsRow(item, txtCol, isDark),
          ),
        );
      },
    );
  }

  Widget _buildNewsRow(News item, Color txtCol, bool isDark) {
    bool isVideo = item.category == 'Videos';
    String thumb = item.images.isNotEmpty ? item.images.first : '';

    if (isVideo) {
      final videoId = YoutubePlayer.convertUrlToId(item.link);
      if (videoId != null) {
        thumb = 'https://img.youtube.com/vi/$videoId/hqdefault.jpg';
      }
    }

    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Hero(
              tag: 'news_${item.id}',
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  imageUrl: thumb,
                  width: 120,
                  height: 100,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(
                    width: 120,
                    height: 100,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
              ),
            ),
            if (isVideo)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.black38,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: AppColor.lightGold,
                  size: 30,
                ),
              ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: isDark ? Colors.white : AppColor.primaryColor,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_month_outlined,
                      size: 12,
                      color: AppColor.accentGold,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.date,
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.remove_red_eye_outlined,
                      size: 12,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${item.views}',
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class NewsHeaderSection extends StatefulWidget {
  const NewsHeaderSection({super.key});

  @override
  State<NewsHeaderSection> createState() => _NewsHeaderSectionState();
}

class _NewsHeaderSectionState extends State<NewsHeaderSection> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients && bannerData.isNotEmpty) {
        int next = (_currentPage + 1) % bannerData.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutQuart,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        SizedBox(
          height: 190,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (int index) => setState(() => _currentPage = index),
            itemCount: bannerData.length,
            itemBuilder: (context, index) {
              final item = bannerData[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    if (!isDark)
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Stack(
                    children: [
                      CachedNetworkImage(
                        imageUrl: item["image"] ?? '',
                        height: 190,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: isDark ? Colors.white10 : Colors.grey[200],
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey,
                          child: const Icon(Icons.error),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.black.withValues(alpha: 0.6),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        top: 25,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item["title"] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                // Adjusted slightly for better fit
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              item["subtitle"] ?? '',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 20,
                        bottom: 25,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            (item["desc"] ?? '').replaceAll('\n', ' '),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              bannerData.length,
              (index) => _buildDot(index == _currentPage, isDark),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDot(bool isActive, bool isDark) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      height: 6,
      width: isActive ? 24 : 6,
      decoration: BoxDecoration(
        color: isActive
            ? (isDark ? Colors.white : const Color(0xFF0052D4))
            : (isDark ? Colors.white24 : const Color(0xFFDDE6F5)),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
