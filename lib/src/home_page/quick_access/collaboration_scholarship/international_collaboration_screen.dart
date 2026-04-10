import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:school_app/widget_cus/text_widget.dart';

import '../../../../constants/app_color.dart';

class InternationalCollaborationScreen extends StatelessWidget {
  const InternationalCollaborationScreen({super.key});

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
          "International Collaboration",
          color: AppColor.lightGold,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: collaborationCountries.length,
              itemBuilder: (context, index) {
                final country = collaborationCountries[index];
                return _buildCountryCard(
                  context,
                  country,
                  cardColor,
                  textColor,
                  isDark,
                );
              },
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildCountryCard(
    BuildContext context,
    Map<String, dynamic> country,
    Color cardBg,
    Color textCol,
    bool isDark,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: EdgeInsets.zero,
          leading: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300, width: 0.5),
            ),
            child: Image.asset(
              country['flag'],
              width: 55,
              height: 35,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.flag, size: 35),
            ),
          ),
          title: TextWidget(
            country['name'],
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: textCol,
          ),
          trailing: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
          ),
          children: [
            if (country['collaborations'] != null &&
                (country['collaborations'] as List).isNotEmpty)
              _buildCollaborationList(country['collaborations'], isDark)
            else
              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: TextWidget(
                  "Information coming soon...",
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollaborationList(List collaborations, bool isDark) {
    final borderColor = Colors.grey.withValues(alpha: 0.4);

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      decoration: BoxDecoration(border: Border.all(color: borderColor)),
      child: Column(
        children: collaborations.map<Widget>((collab) {
          final int index = collaborations.indexOf(collab);
          final bool isLast = index == collaborations.length - 1;

          return Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: isLast
                    ? BorderSide.none
                    : BorderSide(color: borderColor),
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(right: BorderSide(color: borderColor)),
                    ),
                    child: TextWidget(
                      collab['rank'],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border(right: BorderSide(color: borderColor)),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: collab['logo'],
                        fit: BoxFit.contain,
                        placeholder: (_, _) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 1),
                        ),
                        errorWidget: (_, _, _) => const Icon(
                          Icons.business,
                          size: 30,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: CachedNetworkImage(
                        imageUrl: collab['photo'],
                        fit: BoxFit.cover,
                        placeholder: (_, _) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 1),
                        ),
                        errorWidget: (_, _, _) => const Icon(
                          Icons.image,
                          size: 30,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

final List<Map<String, dynamic>> collaborationCountries = [
  {
    "name": "UK",
    "flag": "assets/flag/uk.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://www.acted.org/wp-content/uploads/2020/03/1920px-british-council-logo.svg-.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFc5evk-S81ZEgqFHcY5eYqfi3Dy4b5QL05Q&s",
      },
      {
        "rank": "2",
        "logo":
            "https://cdn.prod.website-files.com/61c2f0954681fbff777838a6/61c3088cf777624fcb809e56_UoG_BLACK.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSCXAIhbjqcgq-eOLaXrFVxTl6djVETQjG10w&s",
      },
      {
        "rank": "3",
        "logo":
            "https://keystoneacademic-res.cloudinary.com/image/upload/c_pad,w_256,h_142/dpr_auto/f_auto/q_auto/v1/element/14/143873_logo7.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLQct5DGVj14g36gELBfkUHTGL-m_KjIlgMg&s",
      },
      {
        "rank": "4",
        "logo":
            "https://media.licdn.com/dms/image/v2/C560BAQFav0Zg6dLkyQ/company-logo_200_200/company-logo_200_200/0/1631375606990?e=2147483647&v=beta&t=aPHaAloy6qzJvsfvhdsEKCPavxSmicPB5P3sJqOV3hM",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIklWZqcO4RpLQqjgi4KQ1ThMVYzNFLDlblA&s",
      },
      {
        "rank": "5",
        "logo":
            "https://universitytranscriptions.co.uk/wp-content/uploads/Regents-University-London.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ29chZSuBWVoE41Cl4ovE5sD9Cgr0NiEVi5w&s",
      },
      {
        "rank": "6",
        "logo": "https://www.gcs.ac.uk/sites/default/files/gcs-logo-web.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROMEuEODOohZyxdeTGWLDHsNzKjBZpCgJPIA&s",
      },
    ],
  },
  {
    "name": "USA",
    "flag": "assets/flag/usa.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://upload.wikimedia.org/wikipedia/commons/thumb/f/fe/Angelo_State_University_logo.svg/3840px-Angelo_State_University_logo.svg.png",
        "photo":
            "https://d13b2ieg84qqce.cloudfront.net/aa11dda18dbf9f6a9dc013d59f7736a568483b96",
      },
      {
        "rank": "2",
        "logo":
            "https://connecteurope.org/sites/default/files/styles/cover_medium/public/2024-08/cisco.png.webp?itok=ysVE4qag",
        "photo":
            "https://cdn.britannica.com/90/194590-050-503325E5/building-Cisco-Systems.jpg",
      },
      {
        "rank": "3",
        "logo":
            "https://documents.highline.edu/ia/marketing/logo/hclogo-2color.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT49aP1ZxMCgka3bhCXDEP_VT8ACYsS1D7CpQ&s",
      },
      {
        "rank": "4",
        "logo":
            "https://images.seeklogo.com/logo-png/48/2/northern-arizona-university-logo-png_seeklogo-483352.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtcWczUkZbiJIqwHEINfT-6XKGWT6QySFqOg&s",
      },
      {
        "rank": "5",
        "logo":
            "https://www.edupac-id.com/wp-content/uploads/2023/05/san-mateo-colleges-of-silicon-valley-logo-300x180.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOKMb-Zu3Vkkup_UGDhn6rht0k9kb3eCDX1g&s",
      },
      {
        "rank": "6",
        "logo":
            "https://upload.wikimedia.org/wikipedia/commons/thumb/2/23/Edmonds_College_Logo.png/1920px-Edmonds_College_Logo.png?_=20210313052129",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ-5j5JqWHCj9hrZJamaw2ddb_OjnMnrVAmHg&s",
      },
      {
        "rank": "7",
        "logo":
            "https://www.wayup.com/cdn/company_logo/kHdN6jt9py_20211221.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_Fobk88JWnMw6ymD_tm0U1HTnpphN4jecFQ&s",
      },
      {
        "rank": "8",
        "logo":
            "https://www.pipersandler.com/sites/default/files/images/custom/mcgraw-hill-education-inc.png",
        "photo":
            "https://bsmedia.business-standard.com/_media/bs/img/article/2023-08/03/full/20230803152233.jpeg",
      },
      {
        "rank": "9",
        "logo":
            "https://nwwineacademy.southseattle.edu/sites/nwwineacademy/files/inline-images/logo_SCfoundation.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQR0TExPAbSwajX4oeokdsO6Gu1nbByDNyvaw&s",
      },
      {
        "rank": "10",
        "logo": "https://uca.edu/magazine/files/2016/02/logo.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSauDY2fXbviaa106-A063zvNB_wxqzVqkHwg&s",
      },
    ],
  },
  {
    "name": "VIETNAM",
    "flag": "assets/flag/vietnam.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://upload.wikimedia.org/wikipedia/commons/f/f5/Logo_van_lang.webp",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQM5QNYBCSjjd3gDYGKOgxnP9VswOd0tU16wQ&s",
      },
    ],
  },
  {
    "name": "SINGAPORE",
    "flag": "assets/flag/singapore.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://eaim.edu.sg/wp-content/uploads/2024/12/EAIM_Eng-300x114.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-8BcrZAiLSyRTlmoqDXrPND0L9znkSiXIKw&s",
      },
      {
        "rank": "2",
        "logo":
            "https://wp.logos-download.com/wp-content/uploads/2021/02/Singapore_Institute_of_Management_Logo.png?dl",
        "photo":
            "https://onesim-production.s3.ap-southeast-1.amazonaws.com/onesim/media/sim-homepage/og%20image/sim-ge-og.jpg?ext=.jpg",
      },
      {
        "rank": "3",
        "logo":
            "https://img.gothru.org/2576/17234038089575069613/overlay/assets/20220216014819.dIDDQR.png?save=optimize",
        "photo": "https://static.mothership.sg/1/2023/12/jcu1.jpg",
      },
      {
        "rank": "4",
        "logo":
            "https://ega.edu.sg/wp-content/uploads/2022/08/Educare-EGA-logo-1.png",
        "photo":
            "https://www.aci-asiapac.aero/f/blog/3502/1200c630/Educare%201.jpg",
      },
    ],
  },
  {
    "name": "NEW ZEALAND",
    "flag": "assets/flag/new_zealand.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://pihms.ac.nz/wp-content/uploads/2021/09/pihms-logo-transparent.png",
        "photo": "https://megastudy.edu.vn/upload/tinymce/BMIHMS-students.jpg",
      },
    ],
  },
  {
    "name": "SWITZERLAND",
    "flag": "assets/flag/switzerland.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://keystoneacademic-res.cloudinary.com/image/upload/c_pad,w_640,h_304/dpr_auto/f_auto/q_auto/v1/element/11/113726_HTMi-Dubai-Logo-updated.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRcCl6-0mro3hQC5JwB03efngch9YsnDGE9Ww6kQUdFtg&s",
      },
      {
        "rank": "2",
        "logo": "https://goswiss.in/wp-content/uploads/2022/01/Bhms_logo_.png",
        "photo":
            "https://media.licdn.com/dms/image/v2/D5622AQGQDvjXvjfEvw/feedshare-shrink_800/B56ZlNz9WXJwAg-/0/1757947107799?e=2147483647&v=beta&t=6ddtjYQs8rO93I1jZLZ3RVGKfarOm75gqlTpyOGqTYw",
      },
    ],
  },
  {
    "name": "MALAYSIA",
    "flag": "assets/flag/malaysia.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://universities.brightvision-og.com/static/img/university_logos/Universiti%20Kuala%20Lumpur%20(UNIKL).png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjkRY9Zdzn0DU1s7DnPVPKemUg6IhuLfD9eQ&s",
      },
      {
        "rank": "2",
        "logo":
            "https://studynext.com/my/sites/default/files/2024-01/institution-taylors-college.png",
        "photo":
            "https://university.taylors.edu.my/content/dam/taylorsrevamp/university/student-life/life-at-campus/clubs-and-societies/taylors-university-student-council/tusc-members/taylors-clubs-and-societies-tusc-group-photo-768x650.png/jcr:content/renditions/cq5dam.web.768.650.webp",
      },
      {
        "rank": "3",
        "logo": "https://www.imaedu.com/img/logo.png",
        "photo": "https://www.imaedu.com/img/newweb-cambodia.1.jpg",
      },
      {
        "rank": "4",
        "logo":
            "https://bucket-my-kl-mynext-website-file-server.oss-ap-southeast-3.aliyuncs.com/219/UTAR.png",
        "photo": "https://pbs.twimg.com/media/HEynnYsbcAAISeu.jpg",
      },
      {
        "rank": "5",
        "logo":
            "https://cdn.prod.website-files.com/67b861ab00707b40050b601f/69417d76c5948e3b7ee9031a_logo_mahsa.png",
        "photo":
            "https://www.easyuni.com/media/institution/photo/2016/03/02/thumbs/12377953_10153720546329892_701496608813847742_o.jpg.600x400_q85_crop-scale.webp",
      },
      {
        "rank": "6",
        "logo":
            "https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=768,fit=crop,q=95/mkbiVaoqzEFPeKuS/skills-academy-logo---transparent-bg-cut-off-5EvjpHi4kGgBSsS1.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAXncXBzovaKmYXyIzWB6UFRA8sgSvXmR9SQ&s",
      },
    ],
  },
  {
    "name": "BANGLADESH",
    "flag": "assets/flag/bangladesh.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://images.squarespace-cdn.com/content/v1/63d0ab0250dc291e4ced9b38/c20f7d9f-7293-477d-ba54-fcc66bb5c06e/NE+HOR+W+TAG.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR29_ULGiNUo_au9DNtIlhf_0tUredyhmhMFLOxIwuAlA&s",
      },
    ],
  },
  {
    "name": "AUSTRALIA",
    "flag": "assets/flag/australia.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://studyabroadeducation.com.np/storage/P8KVZP66F4DdIzKAxAWD2FGC3UKwwl-metac2NjbS5wbmc=-.png",
        "photo":
            "https://sydneycollege.nsw.edu.au/wp-content/uploads/2023/06/gu-12219-1024x728.jpg",
      },
      {
        "rank": "2",
        "logo":
            "https://keystoneacademic-res.cloudinary.com/image/upload/element/15/154121_deakin.png",
        "photo":
            "https://studylink.org/vnt_upload/File/Image/TRUONG_DEAKIN_UNIVERSITY.jpg",
      },
      {
        "rank": "3",
        "logo":
            "https://concordenglishcollege.vic.edu.au/wp-content/uploads/2024/01/cropped-CEC-Logo-blue-purple-orange-01.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1mJCeGbRqN0D_ztpXhyIUulxXpHTSGJCN-w&s",
      },
    ],
  },
  {
    "name": "CHINA",
    "flag": "assets/flag/china.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://upload.wikimedia.org/wikipedia/commons/thumb/e/ec/Tsinghua_University_Logo.svg/1280px-Tsinghua_University_Logo.svg.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSWzwvvHYsaP0VBlf04juNN-98E9mDKS7bP9A&s",
      },
      {
        "rank": "2",
        "logo":
            "https://upload.wikimedia.org/wikipedia/commons/thumb/f/f4/Peking_University_seal.svg/250px-Peking_University_seal.svg.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTiH_zj1lZgHqTXw8nk19HXs1fgDhAefuJIJw&s",
      },
      {
        "rank": "3",
        "logo":
            "https://kids.kiddle.co/images/thumb/4/44/Fudan_University_Logo.svg/210px-Fudan_University_Logo.svg.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSS_Nt75hDH4eIcki-Tyf3YGq_8hI7XM2QG3A&s",
      },
      {
        "rank": "4",
        "logo":
            "https://upload.wikimedia.org/wikipedia/en/thumb/1/16/Zhejiang_University_Logo.svg/250px-Zhejiang_University_Logo.svg.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDH8gKtCOlY2xesWmBZonNxNpgwrPtJA7mMg&s",
      },
      {
        "rank": "5",
        "logo":
            "https://upload.wikimedia.org/wikipedia/en/d/da/Sjtu-logo-standard-red.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfs21Ef3K9jDa48Hf4qtgSw1llinLJp5ahTA&s",
      },
      {
        "rank": "6",
        "logo":
            "https://upload.wikimedia.org/wikipedia/en/thumb/3/3c/Logo_of_University_of_Science_and_Technology_of_China.svg/1280px-Logo_of_University_of_Science_and_Technology_of_China.svg.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ0CjVAYiwIH6qy4jcDcTLRAwiDn0cPkpV9xg&s",
      },
      {
        "rank": "7",
        "logo":
            "https://english.njust.edu.cn/_upload/tpl/04/7c/1148/template1148/images/NJUSTlogo.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2uCo2nH5h2fnRViArnuWcjOivOV1_bByllQ&s",
      },
      {
        "rank": "8",
        "logo":
            "https://www.cucas.cn/subject/chinese_university/images/hustllogo.png",
        "photo": "https://miro.medium.com/1*IU3ZA_OAWmdkI8Xy4bZhfA.jpeg",
      },
      {
        "rank": "9",
        "logo":
            "https://upload.wikimedia.org/wikipedia/en/6/68/Wuhan_University_Logo.png",
        "photo":
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRPNKWa8jI2QPy_PWwV2XIw9ni76YzXV3TEag&s",
      },
      {
        "rank": "10",
        "logo":
            "https://lh5.googleusercontent.com/proxy/9b7urDamsveAM_vdIr49y59_WyIFyCXgDH4cNS-LqeYliaVzitkRbltyWH-2hrqyDdKFZRTuJH0bELFTwK35eNZk09-newKk5MvNAA8CnyPdJSxu78mlcg",
        "photo":
            "https://chinacenter.umn.edu/sites/chinacenter.umn.edu/files/images/thumb/mingda-delegations/2014_harbin.jpg",
      },
    ],
  },
  {
    "name": "CANADA",
    "flag": "assets/flag/canada.png",
    "collaborations": [
      {
        "rank": "1",
        "logo": "https://www.bctransferguide.ca/logos/7219_logo.png",
        "photo":
            "https://static.studyusa.com/school/cdn_6b-LwaUIr0ceJ5R7phmZYUdd5p5RrYoe.jpg?format=webp",
      },
      {
        "rank": "2",
        "logo":
            "https://support.fdu.edu/wp-content/uploads/2023/10/fdu-logo-2023.png",
        "photo":
            "https://innovationsoftheworld.com/wp-content/uploads/2023/12/Deans-and-Directors-2023-1024x640.jpg",
      },
    ],
  },
  {
    "name": "INDONESIA",
    "flag": "assets/flag/indonesia.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://febinfluencer.com/wp-content/uploads/event-manager-uploads/organizer_logo/2021/07/Logo-Binus-University-Universitas-Bina-Nusantara-Original-PNG.png",
        "photo":
            "https://media.licdn.com/dms/image/v2/D5622AQG-Y5vb5ZpbEQ/feedshare-shrink_800/feedshare-shrink_800/0/1697120757064?e=2147483647&v=beta&t=wYo0SMQowm-CfOyqJZKoGTq4phRD1dpVcWcWANlQzF4",
      },
    ],
  },
  {
    "name": "JAPAN",
    "flag": "assets/flag/japan.png",
    "collaborations": [
      {
        "rank": "1",
        "logo":
            "https://upload.wikimedia.org/wikipedia/commons/thumb/f/f6/%E6%B3%95%E6%94%BF%E5%A4%A7%E5%AD%A6%E3%83%AD%E3%82%B4.svg/1280px-%E6%B3%95%E6%94%BF%E5%A4%A7%E5%AD%A6%E3%83%AD%E3%82%B4.svg.png",
        "photo":
            "https://www.global.hosei.ac.jp/dist/assets/images/top/img_global_main.webp",
      },
      {
        "rank": "2",
        "logo":
            "https://www.onc.rcast.u-tokyo.ac.jp/manage/wp-content/uploads/2021/11/hukui.jpg",
        "photo": "https://i.ytimg.com/vi/BFUL9nHI-1k/maxresdefault.jpg",
      },
      {
        "rank": "3",
        "logo":
            "https://www.standyou.com/uploads/20240131024159_file_head_logo.gif",
        "photo": "https://hyogo-humap.jp/content/1514",
      },
      {
        "rank": "4",
        "logo":
            "https://yanagigaura.ed.jp/files/libs/3447/202509221835149730.png?1758533714",
        "photo":
            "https://yanagigaura.ed.jp/files/libs/3032/202406281458572782.jpg",
      },
    ],
  },
];
