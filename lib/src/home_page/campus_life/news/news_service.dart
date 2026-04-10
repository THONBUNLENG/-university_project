

import '../../../../constants/string_extension.dart';
import '../../../../model/model_news.dart';

class NewsService {
  Future<List<News>> fetchNews() async {
    await Future.delayed(const Duration(seconds: 2));

    return [
      // ================= NEWS 1 =================
      News(
        id: 1,
        title: 'Nanjing University 2025 Graduation Ceremony'.tr,
        subtitle: 'Tan Zhemin: "Be a pioneer in the age of AI"'.tr,
        description:
        'On June 22, Nanjing University held the 2025 Postgraduate Graduation Ceremony...'.tr,
        longDescription: '''
On June 22, Nanjing University held the 2025 Postgraduate Graduation Ceremony.
At the ceremony, Tan Zhemin encouraged graduates to embrace innovation and become pioneers in the age of artificial intelligence...
'''.tr,
        images: [
          'https://www.nju.edu.cn/__local/8/83/4C/1EA0F7B41F03D2AB6314A1EA991_A6F47C77_6AC7C.jpg',
          'https://www.nju.edu.cn/__local/8/AC/5F/C1D95CB95AF02A5EA52E8980F72_83A65F3A_3F7FA.jpg',
          'https://www.nju.edu.cn/__local/C/3F/20/12749F2AE0F1B7F8102BD65DCDD_D9644F6C_118DC.jpg',
          'https://www.nju.edu.cn/__local/7/23/EE/CC63E50FE536BE5602D82349153_0526E34A_B2CC.jpg',
          'https://www.nju.edu.cn/__local/D/38/AC/2870910A1CA30AA6CE6EF494FC3_67F6125E_29A7A.jpg',
          'https://www.nju.edu.cn/__local/5/20/2E/4AA8F7ABC30BE9C14B78E326295_FA9B6F9A_12266.jpg',
          'https://www.nju.edu.cn/__local/F/4F/C6/D8D4D2EC4ED9E3AE169FDE8FC44_46BF2090_1204E.jpg',
          'https://www.nju.edu.cn/__local/6/0B/CE/4370F19A4D21FF13A74A051BEB5_8E3C54AF_857A.jpg',
          'https://www.nju.edu.cn/__local/7/02/BE/1CE50BECBF7466544F108E5A109_F291A0A4_696A.jpg',
          'https://www.nju.edu.cn/__local/F/75/6F/340C7B3D892619B42F8B6E37B1F_44A5D830_7FBE.jpg',
        ],
        date: '1 weeks ago'.tr,
        views: 86,
        link: 'https://www.nju.edu.cn/',
        category: 'Daily News',
      ),

      // ================= NEWS 2 =================
      News(
        id: 2,
        title: 'Nanjing University of the Arts'.tr,
        subtitle: 'Admission is going on for March/September Intake'.tr,
        description:
        'Nanjing University of the Arts is the only comprehensive arts institution...'.tr,
        longDescription: '''
Nanjing University of the Arts (南京艺术大学) is the only comprehensive arts institution in Jiangsu Province, China...
'''.tr,
        images: [
          'https://nuaa.cucas.cn/uploads/school/2018/1101/a1a0efcb3bddd0c5d0823da438c1aec3.jpg',
          'https://njunju.nju.edu.cn/_upload/article/images/16/11/bc1369544f6db218cfc888d75045/f4a869f4-37aa-4b58-b74b-0b8099d6ca12.jpg',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTT9VB6Y3DVXoHetxqrgXLZnDpLoPH4mQ7z2w&s',
          'https://nuist.cucas.cn/uploads/school/2023/0303/64a198cb2cde6673cbfaa19cc97002ca.jpg',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRImaXdiUcv5BU-RScEpT_KCuZCWt8xx159lw&s',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZsGjuAU5COkJLAM8zEEu8NMiqa4BkxLuHJg&s',
          'https://nxmuni.com/wp-content/uploads/2024/01/16-1024x663.jpg',
        ],
        date: '2 weeks ago'.tr,
        views: 11177,
        link: 'https://nuaa.cucas.cn/',
        category: 'Announcement',
      ),

      // ================= NEWS 3 =================
      News(
        id: 3,
        title: 'A Brief History of NJU'.tr,
        subtitle: 'Sincerity with Aspiration, Perseverance with Integrity'.tr,
        description:
        'Nanjing University is one of China’s oldest comprehensive universities...'.tr,
        longDescription: '''
Nanjing University, located in the historic city of Nanjing, has played a significant role in the development of China for over 120 years...
'''.tr,
        images: [
          ''
              'https://www.nju.edu.cn/en/images/f3.jpg',
          'https://media.gettyimages.com/id/2206313002/photo/nanjing-china-march-22-2025-students-look-for-employment-opportunities-at-a-job-fair-for-them.jpg?s=612x612&w=0&k=20&c=xSwtjYgBD9OgRUCIFD2ytM2jScy258qdnVq4nV-vh84=',
          'https://media.gettyimages.com/id/71255419/photo/nanjing-china-graduates-throw-their-caps-during-a-graduation-ceremony-at-the-nanjing-university.jpg?s=612x612&w=0&k=20&c=5aE08HoLw4DCMor7oMtb1eHecgTnPJs15xMFwsXhXZc=',
          'https://media.gettyimages.com/id/2153897651/photo/nanjing-china-people-visit-artistic-works-by-students-during-2024-nanjing-university-school.jpg?s=612x612&w=0&k=20&c=ZBIMgRjtKTEaOogadfQzbBWpuJoPgA4zTOS6Ka41pwk=',
          'https://iscl.nju.edu.cn/_upload/article/images/ee/aa/e8e2b7654780bd2dea917968cc90/69f8c5a3-cf47-4164-8ef9-5c49501a5f64.jpg',
        ],
        date: '3 weeks ago'.tr,
        views: 2345,
        link: 'https://www.nju.edu.cn/',
        category: 'Daily News',
      ),

      // ================= NEWS 4 =================
      News(
        id: 4,
        title: 'Video Lecture on Modern Art'.tr,
        subtitle: 'Watch the full lecture online'.tr,
        description: 'A lecture on modern art trends...'.tr,
        longDescription: 'Full video lecture on modern art...'.tr,
        images: [
          'https://youtu.be/ovlCpiNFFfY?si=8kZI5YcvsUlWsudl',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTl3ut_Aqj2i-krOeRQkF0ziwpNIH9F0o8_4Q&s',
          'https://images.adsttc.com/media/images/6841/3d4e/c985/fd01/8a4f/9dfc/slideshow/nanjing-university-suzhou-affiliated-primary-school-tus-design_2.jpg?1749106042',
          'https://media.gettyimages.com/id/1404808419/photo/nanjing-china-graduates-pose-for-a-group-photo-during-the-graduation-ceremony-at-southeast.jpg?s=612x612&w=0&k=20&c=XxxZ9_kMCLfSfFiKyJHSjUjqPdHTTuPt23tbin3HdFE=',
          'https://media.gettyimages.com/id/81642012/photo/nanjing-china-graduates-from-the-nanjing-university-cheer-during-the-degree-conferral-ceremony.jpg?s=612x612&w=0&k=20&c=pN19LclppB2R5KmxICowKL6O3vtu9SiKNaW3DFDmm1M=',
          'https://media.gettyimages.com/id/72313468/photo/nanjing-china-chinese-american-nobel-prize-laureate-of-physics-chen-ning-yang-attends-a.jpg?s=612x612&w=0&k=20&c=34Dgkr3hRyFvt9G9i-vNArSpaH-d8nOPn2-mIx6DDH8=',
        ],
        date: '4 weeks ago'.tr,
        views: 4521,
        link: 'https://youtu.be/ovlCpiNFFfY?si=IxaNuZry0Jsi5lmp',
        category: 'Videos',
      ),

      // ================= NEWS 5 =================
      News(
        id: 5,
        title:
        'My application experience for Juris Masters of Law at Peking and Tsinghua University'.tr,
        subtitle: 'Watch the full lecture online'.tr,
        description:
        'How I got into Peking and Tsinghua University! (Application Process)'.tr,
        longDescription: 'Full video lecture on modern art...'.tr,
        images: [
          'https://youtu.be/fpmcFU85NN8?si=K9v2iNRxBGDSPQiX',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcThMK9smRg4dz6G6RnArhat3bUsoslNMN2khw&s',
          'https://www.nju.edu.cn/__local/A/2C/23/C07058A1CA1FF3FDC06477DE1EF_9CE05339_45892.jpg',
          'https://www.nju.edu.cn/__local/7/10/0D/FD5660863B0F028F7BF8E9F2409_5D7AF834_431EE.jpg',
        ],
        date: '1 weeks ago'.tr,
        views: 6521,
        link: 'https://youtu.be/fpmcFU85NN8?si=K9v2iNRxBGDSPQiX',
        category: 'Videos',
      ),
      // ================= NEWS 6 =================
      News(
        id: 6,
        title:
        'Life as a Tsinghua University student | Studying Chinese at China best university!'.tr,
        subtitle: 'Watch the full lecture online'.tr,
        description:
        'Hey guys! Check out my life as a foreign student studying Chinese at China'
            's best university, Tsinghua University in Beijing. Currently, I'
            'm in the short-term Chinese Language Program for one semester. The classes and homework take up a great deal of my time, but I won'
            't be focussing on that in the video. The video will be mostly showcasing the student life, the campus itself and the surrounding environment. Note that the content is filmed from multiple days. Enjoy!'.tr,
        longDescription: 'Full video lecture on modern art...'.tr,
        images: [
          'https://youtu.be/sAuMM8E5Yak?si=MYXARmf1lG-aNgDY',
          'https://njunju.nju.edu.cn/_upload/article/images/21/83/658f65994b36925ab995bf8d9730/2ee1c4dc-b290-4dbe-86a1-a8f55c5852a7.png',
          'https://upload.wikimedia.org/wikipedia/commons/4/47/%E5%8D%97%E4%BA%AC%E5%A4%A7%E5%AD%B8%E4%BB%99%E6%9E%97%E6%A0%A1%E5%8D%80%E5%9C%96%E6%9B%B8%E9%A4%A8.jpg',
          'https://lh6.googleusercontent.com/proxy/y3X9RE3LPc7x6jDrJ1YdKLGiJ49VTReE7U0b_L0jgHf3dRyC4pRCbJHBgiT-VeR3F65QeEL18Igl-bS0i52KfiHSiuiU63Qarw',
        ],
        date: '1 day'.tr,
        views: 521,
        link: 'https://youtu.be/sAuMM8E5Yak?si=MYXARmf1lG-aNgDY',
        category: 'Videos',
      ),
      // ================= NEWS 7 =================
      News(
        id: 7,
        title: 'Boulevard of cherry blossoms in Nanjing,'.tr,
        subtitle: 'Admission is going on for March/September Intake'.tr,
        description:
        'Nanjing University of the Arts is the only comprehensive arts institution...'.tr,
        longDescription: '''
Nanjing University of the Arts (南京艺术大学) is the only comprehensive arts institution in Jiangsu Province, China...
'''.tr,
        images: [
          'https://media.gettyimages.com/id/1089757364/photo/boulevard-of-cherry-blossoms-in-nanjing-china.jpg?s=612x612&w=gi&k=20&c=wkjjSyD8rVUo0ROpbJHyQpxXqJCc_owlzzzef_mRCn8=',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVM1i7Afp_wO1hXBGWDes2ah_s_NptbN6hWTkzlxh-UQ&s',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ07TqMBsJUyWq2CsYPLyKoLKtyk770olE5SO5BEzK3&s',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmAVZMYj0M8Lj7_5-XNSxxrXLIIEm6MyDcCmTOpMhocg&s',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQe7NaTgMXzXrA0Ov499wElreh_YDHjI9__-cctV87pAg&s',
          'https://intlaffairs.hku.hk/network/wp-content/uploads/2024/06/Nanjing-University.jpg',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXXCzpEhJIRKplterpf6MT82eLWilcZ8ydUg&s',
        ],
        date: '4 weeks ago'.tr,
        views: 12955,
        link: 'https://nuaa.cucas.cn/',
        category: 'Announcement',
      ),
    ];
  }
}
final List<Map<String, String>> bannerData = [
  {
    "image": "https://media.istockphoto.com/id/1588288383/photo/back-view-of-student-raising-his-hand-to-answer-teachers-question-during-education-training.jpg?s=612x612&w=0&k=20&c=ZSyPrLqe6WdE81WXiESD5AqIVw1a7hKv85UI5I-Vwco=",
    "title": "ADMISSION OPEN",
    "subtitle": "Academic Year 2026",
    "desc": "Apply\nNow",
  },
  {
    "image": "https://images.squarespace-cdn.com/content/v1/61ee8139f2e39f1db30eac16/1675127919572-JDRTWCOGOJ9H24MLE6YG/220521-undergrad-417_WEB.jpg",
    "title": "GRADUATION DAY",
    "subtitle": "Class of 2026",
    "desc": "View\nGallery",
  },
  {
    "image": "https://www.bdu.edu.et/eitex/sites/default/files/inline-images/library.jpg",
    "title": "DIGITAL LIBRARY",
    "subtitle": "24/7 Online Access",
    "desc": "Start\nReading",
  },
  {
    "image": "https://images.unsplash.com/photo-1524178232363-1fb2b075b655?q=80&w=1000&auto=format&fit=crop",
    "title": "CAMPUS TOUR",
    "subtitle": "Explore Our Facilities",
    "desc": "Book\nVisit",
  },
  {
    "image": "https://images.unsplash.com/photo-1519389950473-47ba0277781c?q=80&w=1000&auto=format&fit=crop",
    "title": "TECH WORKSHOP",
    "subtitle": "Coding & Robotics",
    "desc": "Join\nNow",
  },
  {
    "image": "https://images.unsplash.com/photo-1523240795612-9a054b0db644?q=80&w=1000&auto=format&fit=crop",
    "title": "STUDENT LIFE",
    "subtitle": "Clubs & Communities",
    "desc": "Get\nInvolved",
  },
  {
    "image": "https://www.shutterstock.com/image-photo/concept-student-success-scholarships-students-600nw-2514250927.jpg",
    "title": "SCHOLARSHIPS",
    "subtitle": "Financial Aid Available",
    "desc": "Check\nEligibility",
  },
  {
    "image": "https://images.unsplash.com/photo-1571260899304-425eee4c7efc?q=80&w=1000&auto=format&fit=crop",
    "title": "EXAM SCHEDULE",
    "subtitle": "Mid-Term Updates",
    "desc": "Download\nPDF",
  },
  {
    "image": "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?q=80&w=1000&auto=format&fit=crop",
    "title": "RESEARCH HUB",
    "subtitle": "Global Innovations",
    "desc": "Learn\nMore",
  },
  {
    "image": "https://www.otago.ac.nz/__data/assets/image/0022/556240/College-sports-day-competition-fullwidth.jpg",
    "title": "SPORTS DAY",
    "subtitle": "Annual Championship",
    "desc": "Game\nOn",
  },
  {
    "image": "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1000&auto=format&fit=crop",
    "title": "IT SUPPORT",
    "subtitle": "E-Learning Assistance",
    "desc": "Get\nHelp",
  },
  {
    "image": "https://images.unsplash.com/photo-1529070538774-1843cb3265df?q=80&w=1000&auto=format&fit=crop",
    "title": "LANGUAGE LAB",
    "subtitle": "Master New Skills",
    "desc": "Sign\nUp",
  },
  {
    "image": "https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?q=80&w=1000&auto=format&fit=crop",
    "title": "ALUMNI NETWORK",
    "subtitle": "Stay Connected",
    "desc": "Join\nUs",
  },
  {
    "image": "https://images.unsplash.com/photo-1531482615713-2afd69097998?q=80&w=1000&auto=format&fit=crop",
    "title": "CAREER FAIR",
    "subtitle": "Meet Top Employers",
    "desc": "Register\nFree",
  },
];