import 'package:flutter/material.dart';
import '../../constants/app_color.dart';
import '../../widget_cus/text_widget.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColor.buttonColor,
        elevation: 0,
        centerTitle: true,
        title:TextWidget(
          'Home Page',
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
         TextWidget(
              'Welcome back!',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColor.textColor,
            ),
            const SizedBox(height: 20),
            // Add your content cards or widgets here
          ],
        ),
      ),
    );
  }
}