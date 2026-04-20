import 'package:school_app/src/home_page/quick_access/collaboration_scholarship/collaboration_scholarship_screen.dart';
import 'package:school_app/src/home_page/quick_access/contact/contact_screen.dart';
import 'package:school_app/src/home_page/quick_access/location/location_screen.dart';
import 'package:school_app/src/home_page/quick_access/main_extra/main_extra_screen.dart';
import 'package:school_app/src/home_page/quick_access/soclal_media/social_media_screen.dart';
import 'package:school_app/src/home_page/quick_access/tuition/tuition_screen.dart';
import 'package:school_app/src/home_page/quick_access/university_overview/university_overview_screen.dart';
import 'package:school_app/src/home_page/quick_access/website/website_screen.dart';

class News {
  final String title, date, image, category, content;

  News({
    required this.title,
    required this.date,
    required this.image,
    required this.category,
    this.content =
        "Detailed information about this event will be shown here...",
  });
}

final List<News> newsList = [
  News(
    title: "BELTEL University Welcome New Students for 2026",
    date: "2026-01-20",
    image:
        "https://www.beltei.edu.kh/storage/app/posters/3/N9S6Sb6KAmdy9u6shdccCqZ5Rrdq0cmfDguNl1Qo.jpg",
    category: "Education",
  ),
  News(
    title: "New Achievement in AI Research at BELTEL School",
    date: "2026-01-18",
    image:
        "https://i0.wp.com/www.publicsource.org/wp-content/uploads/2025/09/20250916-Hempfield-AI-use-in-Schools-01brighter.jpg?fit=1800%2C1198&ssl=1",
    category: "Technology",
  ),
  News(
    title: "Nanjing University - Chinese Government Scholarship",
    date: "Deadline: Nov 1, 2025 – Jan 20, 2026",
    image:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNKn0zR-Ntnt_mNu4hWdxaJaGF_vfMF82S2w&s",
    category: "Scholarship",
  ),
];

final List<Map<String, dynamic>> announcementData = [
  {
    "text": "BELTEL University\nExchange Programme",
    "important": true,
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-LePEqVAkMMPFtKiI3CXFyHLXmpR0LCfr-A&s",
  },
  {
    "text": "System Update\nMaintenance",
    "important": true,
    "image":
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5rs9OVovo6zQRGv4EMtXvkpPkDcas3k0wqg&s",
  },
  {
    "text": "Library Hours\nExtended",
    "important": false,
    "image":
        "https://www.beltei.edu.kh/asset/img/university/facility/library/3.png",
  },
];

final List<Map<String, dynamic>> itemsList = [
  {
    "image": "assets/icon/location.png",
    "label": "location",
    "page": (context) => LocationScreen(),
  },
  {
    "image": "assets/icon/website.png",
    "label": "webSite",
    "page": (context) => WebViewScreen(url: "https://www.beltei.edu.kh/biu"),
  },
  {
    "image": "assets/icon/tuition_fee.png",
    "label": "tuition",
    "page": (context) => TuitionFeesScreen(),
  },
  {
    "image": "assets/icon/contact.png",
    "label": "contact",
    "page": (context) => ContactsScreen(),
  },
  {
    "image": "assets/icon/social_media.png",
    "label": "social_media",
    "page": (context) => SocilaMediaScreen(),
  },
  {
    "image": "assets/icon/collaboration.png",
    "label": "collaboration_scholarship",
    "page": (context) => CollaborationScreen(),
  },
  {
    "image": "assets/icon/event.png",
    "label": "main_extra",
    "page": (context) => MainExtraScreen(),
  },
  {
    "image": "assets/icon/overview.png",
    "label": "University Overview",
    "page": (context) => UniversityOverviewScreen(),
  },
];

final List<String> imgList = [
  'https://biu-liard.vercel.app/img/home/slide1.jpg',
  'https://www.beltei.edu.kh/storage/app/posters/3/N9S6Sb6KAmdy9u6shdccCqZ5Rrdq0cmfDguNl1Qo.jpg',
  'https://www.beltei.edu.kh/asset/img/university/campus/HQ.png',
  'https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/559572576_797537206358523_6098682773186355990_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=13d280&_nc_ohc=F6Mq7OEZJ_8Q7kNvwF0SmDF&_nc_oc=AdoFFqGntaQtY_vO_EmB6p0XDxc-tO0MJuFyu7BveIfFkXY7dOt-EhMpFIWM8ean_tU&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=D3qyqcUd8XliUUgf7YQR0Q&_nc_ss=7a3a8&oh=00_Af0b6CnMaXU1NK0q3443b1XtqliTXOetKUGsXq9YlA2xCg&oe=69EB53A4',
  'https://biu-liard.vercel.app/img/home/slide%20business.jpg',
];
