import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:lottie/lottie.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../constants/app_color.dart';

class MainExtraScreen extends StatelessWidget {
  const MainExtraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color bgColor = isDark
        ? const Color(0xFF121212)
        : const Color(0xFFF8F9FA);
    final Color cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final Color textColor = isDark ? Colors.white : const Color(0xFF2C3E50);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          "Main Extra",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: extraPrograms.isEmpty
          ? const EmptyStateWidget()
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: extraPrograms.length,
              itemBuilder: (context, index) {
                final item = extraPrograms[index];
                return _buildExtraCard(
                  context,
                  item['title'] ?? 'No Title',
                  item['image'] ?? '',
                  cardColor,
                  textColor,
                  isDark,
                );
              },
            ),
    );
  }

  Widget _buildExtraCard(
    BuildContext context,
    String title,
    String imageUrl,
    Color cardBg,
    Color textCol,
    bool isDark,
  ) {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 8,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            HapticFeedback.lightImpact();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ExtraDetailsScreen(title: title),
              ),
            );
          },
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
                child: SizedBox(
                  width: 130,
                  height: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: isDark ? Colors.white10 : Colors.grey[200],
                      child: const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xFF009688),
                          ),
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: isDark ? Colors.white10 : Colors.grey[300],
                      child: const Icon(
                        Icons.broken_image_outlined,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: textCol,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExtraDetailsScreen extends StatelessWidget {
  final String title;

  const ExtraDetailsScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF121212)
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        leading: const BackButton(color: AppColor.lightGold),
        title: TextWidget(
          title,
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/lottie/not-found.json',
                width: 250,
                height: 250,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.insert_drive_file_outlined,
                  size: 100,
                  color: isDark ? Colors.white24 : Colors.grey[400],
                ),
              ),
              const SizedBox(height: 20),
              // TextWidget(
              //   "We are still working on this section. Please check back later!",
              //   textAlign: TextAlign.center,
              //   fontSize: 14,
              //   color: isDark ? Colors.white54 : Colors.grey[600],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String message;
  final String lottiePath;

  const EmptyStateWidget({
    super.key,
    this.message = "No items found",
    this.lottiePath = 'assets/lottie/not-found.json',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            lottiePath,
            width: 200,
            height: 200,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.find_in_page_outlined,
              size: 80,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

final List<Map<String, String>> extraPrograms = [
  {
    "title": "BELTEI IU Talk",
    "image":
        "https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/439320944_122093236682301020_8194012551158831460_n.jpg?_nc_cat=111&ccb=1-7&_nc_sid=1d70fc&_nc_ohc=7FGkjKXAVjIQ7kNvwFV1h5P&_nc_oc=AdotfpdGeqii-C14kRPjqqptD8_WFwX4iaTUoyn40fWe_3_tuI2ogcGR5BVS-UMnn5k&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=vnyN_AV9uqKo9Sn1THRzhQ&_nc_ss=7a3a8&oh=00_Af2Pjflduy5NSsFgFPMDtOoces6UCJnPJSrYh1juIfSmvA&oe=69DA4817",
  },
  {
    "title": "Experience sharing program",
    "image":
        "https://www.beltei.edu.kh/storage/app/posters/2/KV6RURS4Y37OsiI8DrvR57Yj7N3QIqcY4sOhgiNp.jpg",
  },
  {
    "title": "Public speaking competition",
    "image": "https://www.beltei.edu.kh/asset/img/biu/speaking/Year2_eng.png",
  },
  {
    "title": "Debate competition",
    "image":
        "https://schoolscambodia.com/wp-content/uploads/2026/03/BELTEI-International-University-Debate-Competition-Season-3-2026.jpg",
  },
  {
    "title": "Field Trip",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTvk3MlOplE41UPSk62pLnW54Wf46rjmlh9g&s",
  },
  {
    "title": "Practical Training",
    "image":
        "https://www.chiefbank.com.kh/Upload/media/album/128/370145711_685977253562599_7476723553270051968_n.jpg",
  },
  {
    "title": "Multi-Cultural Program",
    "image":
        "https://educationcambodia.org/wp-content/uploads/2026/02/BELTEI-International-School-Celebrates-Student-Excellence-at-National-IMA-Competition-scaled.webp",
  },
  {
    "title": "Video Documentary Program",
    "image":
        "https://www.beltei.edu.kh/asset/img/new-structure-beltei-group-official-2019.jpg",
  },
  {
    "title": "Writing Competition Program",
    "image":
        "https://scontent.fpnh19-1.fna.fbcdn.net/v/t1.6435-9/35374526_1762229393856662_6886041471342870528_n.jpg?_nc_cat=106&ccb=1-7&_nc_sid=f798df&_nc_ohc=aJ_Wj1x9dLUQ7kNvwEZmGwi&_nc_oc=Adq-6aDSfdvqIp1H-L7vWFNDLePtlv7ex6aQHlNh_35_58nBb080mHk_7Uuft6MV7iE&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=YeDR8isE4YVJ-nSd9Byj7g&_nc_ss=7a3a8&oh=00_Af2dKp8-gWF9PWQF7sU34P4jmeZp0iCYlhtR3JgO2aQ4xQ&oe=69FBDEB6",
  },
];
