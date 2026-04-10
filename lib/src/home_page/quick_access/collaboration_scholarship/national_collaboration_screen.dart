import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../constants/app_color.dart';

class NationalCollaborationScreen extends StatelessWidget {
  const NationalCollaborationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color borderColor = isDark ? Colors.white12 : Colors.grey.shade300;
    final Color cardBg = isDark ? const Color(0xFF1E1E1E) : Colors.white;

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
          "National Collaboration",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF1B3D6D),
                borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: Image.asset(
                        'assets/flag/cambodia.png',
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.flag,
                              color: Colors.white,
                              size: 20,
                            ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    TextWidget(
                      "Cambodia",
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
            ),

            Container(
              decoration: BoxDecoration(
                color: cardBg,
                border: Border.all(color: borderColor),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(8),
                ),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: nationalCollaborations.length,
                separatorBuilder: (context, index) =>
                    Divider(height: 1, color: borderColor),
                itemBuilder: (context, index) {
                  return _buildCollabRow(
                    context,
                    nationalCollaborations[index],
                    isDark,
                    borderColor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollabRow(
    BuildContext context,
    Map<String, String> data,
    bool isDark,
    Color borderColor,
  ) {
    return InkWell(
      onTap: () => _openWebView(context, data['url']!, data['name']!),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 45,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: borderColor)),
              ),
              child: Text(
                data['id']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  border: Border(right: BorderSide(color: borderColor)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      data['logo']!,
                      height: 40,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.business,
                        color: Colors.grey,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 6),

                    TextWidget(
                      data['name']!,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: CachedNetworkImage(
                    imageUrl: data['image']!,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 1),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.image_not_supported, size: 20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openWebView(BuildContext context, String url, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CollaborationWebView(url: url, title: title),
      ),
    );
  }
}

class CollaborationWebView extends StatefulWidget {
  final String url;
  final String title;

  const CollaborationWebView({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  State<CollaborationWebView> createState() => _CollaborationWebViewState();
}

class _CollaborationWebViewState extends State<CollaborationWebView> {
  late final WebViewController _controller;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) => setState(() => _loading = false),
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        title: TextWidget(
          widget.title,
          color: AppColor.lightGold,
          fontSize: 16,
          maxLines: 2,
          textAlign: TextAlign.center,
          fontWeight: FontWeight.bold,
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        centerTitle: true,
        leading: const BackButton(color: AppColor.lightGold),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_loading)
            const Center(
              child: CircularProgressIndicator(color: AppColor.lightGold),
            ),
        ],
      ),
    );
  }
}

final List<Map<String, String>> nationalCollaborations = [
  {
    "id": "1",
    "name": "Ministry of Education, Youth and Sport (MoEYS)",
    "logo": "assets/images/ministry_education.png",
    "image":
        "https://storage.googleapis.com/aceweb-bucket-261225/uploads/2025/10/1-1.png",
    "url": "https://moeys.gov.kh/en",
  },
  {
    "id": "2",
    "name": "Accreditation Committee of Cambodia (ACC)",
    "logo": "assets/images/acc.png",
    "image":
        "https://cam-ed.edu.kh/wp-content/uploads/2022/08/ACC-mid-term-review-2022-1-800x433.jpg",
    "url":"https://acc.gov.kh/",
  },
  {
    "id": "3",
    "name": "Cambodian Higher Education Association",
    "logo": "assets/images/education_association.png",
    "image":
        "https://www.aunsec.org/application/files/3416/9768/6751/CALOHEA_NMatSRU_Pic_1.jpg",
    "url":"https://www.ccc-cambodia.org/en/ngodb/ngo-information/1921"

  },
  {
    "id": "4",
    "name": "Ministy of information ",
    "logo": "assets/images/ministy_information.png",
    "image":
        "https://storage.googleapis.com/rnk/post/202603/ZBmsRrzzhp93evUOOOPkCl8WSuQOzyLvW4vHpgdH.jpg",
    "url":"https://www.information.gov.kh/"
  },
  {
    "id": "5",
    "name": "Ministry of Land Management Urban Planning and Construction",
    "logo": "assets/images/ministry_land_management.png",
    "image":
        "https://ddprule.org/wp-content/uploads/2024/03/MOLM1-1024x768.jpg",
    "url":"https://mlmupc.gov.kh/"
  },
  {
    "id": "6",
    "name": "Ministry of Post and Telecommunications",
    "logo": "assets/images/telecommunications.png",
    "image":
        "https://cambodiainvestmentreview.com/wp-content/uploads/2024/07/smart-1-scaled.jpg",
    "url":"https://mptc.gov.kh/en/"
  },
  {
    "id": "7",
    "name": "Ministry of Labour and Vocational Training",
    "logo": "assets/images/vocational_training.png",
    "image":
        "https://www.eria.org/uploads/news/20240708/eria-president-pays-courtesy-visit-to-minister-of-labour-and-vocational-training-of-the-kingdom-of-cambodia.webp/",
    "url":"https://www.mlvt.gov.kh/"
  },
  {
    "id": "8",
    "name": "Ministry of Tourism",
    "logo": "assets/images/ministry_tourism.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfLUnC6LPw9b058ZgVShYGZDHqZioS3k9uFg&s",
    "url":"https://tourism.gov.kh/en/"
  },
  {
    "id": "9",
    "name": "Council for the Development of Cambodia",
    "logo": "assets/images/development_cambodia.png",
    "image":
        "https://mediaen.vietnamplus.vn/images/93e9180cea3d68a5f4517233fda82d9e1e75792099b153bedc13c283c4779fe70a17491a14cda41da071f674a27ef1cb/cambodia.jpg",
    "url":"https://cdc.gov.kh/"
  },
  {
    "id": "10",
    "name": "The Bar Association of The Kingdom of Cambodia",
    "logo": "assets/images/kingdom_cambodia.png",
    "image":
        "https://www.khmertimeskh.com/wp-content/uploads/2024/10/91727.jpg",
    "url":"https://bakc.org.kh/index.php/km/"
  },
  {
    "id": "11",
    "name": "The Extraordinary Chambers in the Courts of Cambodia",
    "logo": "assets/images/courts_cambodia.png",
    "image":

        "https://upload.wikimedia.org/wikipedia/commons/3/33/Extraordinary_Chambers_in_the_Courts_of_Cambodia_-_Initial_Hearing_Case_002.jpg",
    "url":"https://cja.org/what-we-do/litigation/khmer-rouge-trials/related-resources/the-extraordinary-chambers-in-the-courts-of-cambodia-eccc/"
  },
  {
    "id": "12",
    "name": "Cambodia 4.0 Center",
    "logo": "assets/images/Cambodia_4.0.png",
    "image":
        "https://cambodia4point0.org/images/thumbnails/2026-04-02-08-17-39-1775117859.jpg",
    "url":"https://cambodia4point0.org/kh"
  },
  {
    "id": "13",
    "name": "Sofitel Phnom Penh Phokeethra",
    "logo": "assets/images/sofitel.png",
    "image":
        "https://www.khmertimeskh.com/wp-content/uploads/2023/10/IMG_3151-1.jpg",
    "url":"https://www.sofitel-phnompenh-phokeethra.com/"
  },
  {
    "id": "14",
    "name": "Hyatt Regency",
    "logo": "assets/images/Hyatt_Regency.png",
    "image":
        "https://www.khmertimeskh.com/wp-content/uploads/2022/08/IMG_27082022_074441-750x440.jpg",
    "url":"https://www.hyatt.com/hyatt-regency/en-US/pnhrp-hyatt-regency-phnom-penh"

  },
  {
    "id": "15",
    "name": "ROSEWOOD Phnom Penh",
    "logo": "assets/images/rosewood.png",
    "image": "https://pbs.twimg.com/media/G_5Ra2PbUAA-Kub.jpg",
    "url":"https://www.rosewoodhotels.com/en/phnom-penh"
  },
  {
    "id": "16",
    "name": "Fairfield by Marriott Phnom Penh",
    "logo": "assets/images/fairfield.png",
    "image":
        "https://www.khmertimeskh.com/wp-content/uploads/2017/05/files+news+38230+1494437359.jpg"
    ,
    "url":"https://www.marriott.com/en-us/hotels/pnhfi-fairfield-phnom-penh/overview/"

  },
  {
    "id": "17",
    "name": "Courtyard by Marriott Phnom Penh",
    "logo": "assets/images/courtyard.png",
    "image":
        "https://media.licdn.com/dms/image/v2/D5622AQGXGlQCKun1UA/feedshare-shrink_800/B56ZyYAOtkIAAg-/0/1772076723821?e=2147483647&v=beta&t=D6TPiqcNM2W-_W6m_bC-RkAExoUaH9nnYaWGD77fo3A",
    "url":"https://www.marriott.com/en-us/hotels/pnhcy-courtyard-phnom-penh/overview/"
  },
  {
    "id": "18",
    "name": "Sokha Phnom Penh Hotel & Residence",
    "logo": "assets/images/sokha.png",
    "image":
        "https://media.licdn.com/dms/image/v2/D5622AQHgGiN9EnaKZA/feedshare-shrink_800/B56ZPTFPzFGsAo-/0/1734413191939?e=2147483647&v=beta&t=3R5gM_ez3OkkrjTkpEHpdHT2j3f8RuYCagxcPRvAleI",
  "uel":"https://www.sokhahotels.com.kh/phnompenh/"

  },
  {
    "id": "19",
    "name": "Himawari Hotel Apartments",
    "logo": "assets/images/himawari_hotel.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSYdTS15lWoPWZGZyFjBGD08_IKsCWI2pjsDA&s",
    "url":"https://www.himawarihotel.com/"
  },
  {
    "id": "20",
    "name": "Elite Hospitality Management",
    "logo": "assets/images/elite.png",
    "image":
        "https://cdn.ehmcambodia.com/wp-content/uploads/2025/12/EHM-Management-inspires-future-leaders.jpg?strip=all&fit=800%2C420",
      "url":"https://elitehm.com/"
  },
  {
    "id": "21",
    "name": "Cambodia Angkor Air",
    "logo": "assets/images/cambodia_angkor_air.png",
    "image":
        "https://ttgasia.2017.ttgasia.com/wp-content/uploads/sites/2/2024/05/Cambodia_Angkor_Air__20240514122313_IMG_6269_640.jpeg",
    "url":"https://angkorair.com/"
  },
  {
    "id": "22",
    "name": "Chief Bank",
    "logo": "assets/images/chief_bank.png",
    "image": "https://www.chiefbank.com.kh/Upload/media/album/104/3.jpg",
    "url":"https://www.chiefbank.com.kh/"
  },
  {
    "id": "23",
    "name": "Phnom Penh Commercial Bank (PPCBank)",
    "logo": "assets/images/ppc_bank.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR30ANrastP-kABK4KneLaKCDAClfXop9ZfBpi5z_JFwQ&s",
    "url":"https://www.ppcbank.com.kh/"
  },
  {
    "id": "24",
    "name": "Prudential (Cambodia) Life Assurance",
    "logo": "assets/images/prudential.png",
    "image":
        "https://www.khmertimeskh.com/wp-content/uploads/2023/04/57682.jpg",
    "url":"https://www.prudential.com.kh/en/"
  },
  {
    "id": "25",
    "name": "Yours Humanly",
    "logo": "assets/images/yours_humanly.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSD56iBopHAukkrIiU60l7DeUSlhXNlAc62Bg&s",
    "url":"https://yourshumanly.org/"
  },
  {
    "id": "26",
    "name": "Pour un Sourire d'Enfant (PSE)",
    "logo": "assets/images/PSE.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQymhIb0_-yUNs1NKPl7FL58ehjYwIZJJk7Ig&s",
    "url":"https://www.pse.ong/"
  },
  {
    "id": "27",
    "name": "Koha Free Library System",
    "logo": "assets/images/koha.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQk8cYV8A83814YS8cTYwv9sROauf8wKx_lQ&s",
    "url":"https://koha-community.org/"
  },
  {
    "id": "28",
    "name": "Library Hub",
    "logo": "assets/images/library_hub.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRyE-3B21WO5wPDM4uQqipjENgl0-h5Uyx0Rg&s",
    "url":"https://sites.google.com/cisp.edu.kh/libraryhubcis/home"
  },
  {
    "id": "29",
    "name": "Huawei Cambodia",
    "logo": "assets/images/huawei.png",
    "image":
        "https://www.khmertimeskh.com/wp-content/uploads/2022/09/220819-122370.jpg",
    "url":"https://consumer.huawei.com/kh/"
  },
  {
    "id": "30",
    "name": "Wow Now",
    "logo": "assets/images/wow_now.png",
    "image":
        "https://www.princeholdinggroup.com/wp-content/uploads/2022/05/prince-bank-wownow-img.jpg",
    "url":"https://www.wownow-kh.com/"

  },
  {
    "id": "31",
    "name": "Golden Fortune Derivative Exchange",
    "logo": "assets/images/golden.png",
    "image":
        "https://image.freshnewsasia.com/2021/id-021/fn-2021-11-27-09-56-25-1.jpg",
    "url":"https://gfdexchange.com.kh/"
  },
  {
    "id": "32",
    "name": "MR Training and Jobs Center",
    "logo": "assets/images/mr_training.png",
    "image":
        "https://s3.ams.com.kh/economy/2022/06/MRTrainingJobsCenter-5-scaled.jpg",
    "url":"https://www.mrtrainingandjobscenter.com.kh/"
  },
  {
    "id": "33",
    "name": "Poscar Digital",
    "logo": "assets/images/poscar_digital.png",
    "image": "https://www.scgjwd.com/uploads/scgjwd-mou-sripathum.webp",
    "url":"https://poscardigital.com/"
  },
  {
    "id": "34",
    "name": "First Cambodia",
    "logo": "assets/images/first_cambodia.png",
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQ-FVjyxFGg6lyLA2PdEHtJg-Rj-Wc5e5aWg&s",
    "url":"https://firstcambodia.com.kh/"
  },
  {
    "id": "35",
    "name": "Expert Education and Visa Service",
    "logo": "assets/images/expert_education.png",
    "image":
        "https://image.freshnewsasia.com/2021/2026/02/fn-2026-02-28-01-19-02-552.jpg",
    "url":"https://experteducation.com/cambodia/"
  },
  {
    "id": "36",
    "name": "Vireak Buntham Group Resort",
    "logo": "assets/images/vireak_buntham.png",
    "image":
        "https://media.licdn.com/dms/image/v2/D5622AQGvoYtrTbRVpQ/feedshare-shrink_800/B56ZroClFeLIAg-/0/1764829583071?e=2147483647&v=beta&t=ufcT0cWwrTrN3BIuqeOOEQ3WshJKnHrFL1fWWiQFVHA",
    "url":"https://www.vireakbunthamgroup.com/resort"
  },
  {
    "id": "37",
    "name": "Chinese Learning Testing Center",
    "logo": "assets/images/chinese_learning.png",
    "image":
        "https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/505694261_1012929584341217_1604803155377407909_n.jpg?_nc_cat=109&ccb=1-7&_nc_sid=13d280&_nc_ohc=be_dar6zM0oQ7kNvwFzXVmR&_nc_oc=AdrhNco6-JrkulnAYYbr1pmASqsOQZo3n4RoCjVOHu1lx571HwTQQ-G5sEVr3UamWrE&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=TUvYb6Ti2aZOTLWDYRhvvQ&_nc_ss=7a3a8&oh=00_Af1BIOxyCMg-tMTYhmDr6hQmQUN0u5UM8O_QLEGFiaJG6Q&oe=69DBA06C",
    "url":"https://www.chinesetest.cn/"
  },
  {
    "id": "38",
    "name": "De Montfort University Cambodia",
    "logo": "assets/images/de_montfort_university.png",
    "image":
        "https://cambodiainvestmentreview.com/wp-content/uploads/2024/08/454585394_833880502176385_5891694703583111558_n.jpg",
    "uel":"https://dmuc.edu.kh/"
  },
  {
    "id": "39",
    "name": "APSARA TV",
    "logo": "assets/images/apsara_tv.png",
    "image":
        "https://asset.ams.com.kh/central/media/2024/03/photo_2024-03-30_07-40-10-1024x682.jpg",
    "url":"https://ams.com.kh/"
  },
  {
    "id": "40",
    "name": "Investment Corporation",
    "logo": "assets/images/investment.png",
    "image":
        "https://www.cgcc.com.kh/wp-content/uploads/2022/01/photo_2022-01-27_15-58-37.jpg",
    "url":"https://www.ocic.com.kh/"
  },
];
