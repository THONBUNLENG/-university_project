import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../../../constants/app_color.dart';
import '../../../../constants/string_extension.dart';
import '../../../../model/model_news.dart';
import '../../../../widget_cus/text_widget.dart';

class NewsDetailScreen extends StatefulWidget {
  final News newsItem;

  const NewsDetailScreen({super.key, required this.newsItem});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  int currentPage = 0;
  late PageController _pageController;
  YoutubePlayerController? _youtubeController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);

    if (widget.newsItem.category == 'Videos' &&
        widget.newsItem.link.isNotEmpty) {
      final videoId = YoutubePlayer.convertUrlToId(widget.newsItem.link);
      if (videoId != null) {
        _youtubeController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
        )..addListener(_onYoutubePlayerStateChange);
      }
    }
  }

  void _onYoutubePlayerStateChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _pageController.dispose();
    _youtubeController?.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final item = widget.newsItem;

    return YoutubePlayerBuilder(
      onExitFullScreen: () {
        SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      },
      player: YoutubePlayer(
        controller:
            _youtubeController ?? YoutubePlayerController(initialVideoId: ''),
        showVideoProgressIndicator: true,
        progressIndicatorColor: AppColor.accentGold,
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            flexibleSpace: Container(
              decoration: const BoxDecoration(gradient: BrandGradient.luxury),
            ),
            iconTheme: const IconThemeData(color: AppColor.lightGold),
            title: Text(
              'NEWS DETAIL'.tr,
              style: TextStyle(
                color: AppColor.lightGold,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 1.2,
              ),
            ),
            centerTitle: true,
            elevation: 0,
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                item.category == 'Videos' && _youtubeController != null
                    ? player
                    : _buildMainImage(item, isDark),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : AppColor.primaryColor,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 15),
                      _buildMetadata(item),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: Colors.black12,
                        ),
                      ),
                      TextWidget(
                        item.description,
                        fontSize: 15,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                      const SizedBox(height: 35),
                      _buildSwipeGallery(context, item, isDark),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMainImage(News item, bool isDark) {
    if (item.images.isEmpty) return const SizedBox.shrink();

    return Hero(
      tag: 'news_${item.id}',
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: isDark ? Colors.black : Colors.white,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          child: CachedNetworkImage(
            imageUrl: item.images.first,
            height: 260,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 260,
              color: isDark ? Colors.white10 : Colors.grey[200],
              child: const Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => Container(
              height: 260,
              color: Colors.grey[300],
              child: const Icon(
                Icons.broken_image,
                size: 50,
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetadata(News item) {
    return Row(
      children: [
        const Icon(
          Icons.calendar_today_rounded,
          size: 14,
          color: AppColor.accentGold,
        ),
        const SizedBox(width: 6),
        Text(
          item.date,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 20),
        const Icon(Icons.remove_red_eye_rounded, size: 16, color: Colors.grey),
        const SizedBox(width: 6),
        Text(
          '${item.views} ${"views".tr}',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildSwipeGallery(BuildContext context, News item, bool isDark) {
    final List<String> galleryImages = item.images
        .where(
          (url) => !url.contains('youtube.com') && !url.contains('youtu.be'),
        )
        .skip(1)
        .toList();

    if (galleryImages.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.photo_library_rounded,
                  color: AppColor.accentGold,
                  size: 20,
                ),
                const SizedBox(width: 8),
                TextWidget(
                  "IMAGE GALLERY".tr,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                  letterSpacing: 1.0,
                ),
              ],
            ),
            Text(
              "${currentPage + 1} / ${galleryImages.length}",
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _pageController,
            itemCount: galleryImages.length,
            onPageChanged: (i) => setState(() => currentPage = i),
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl: galleryImages[index],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
