import 'package:flutter/material.dart';

import '../../../widget_cus/text_widget.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const LoginPage(),
    );
  }
}

// --- LOGIN PAGE ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    String id = _idController.text.trim();

    setState(() => _isLoading = false);

    if (id.startsWith('S')) {
      _navigateTo(StudentDashboard(id: id));
    } else if (id.startsWith('L')) {
      _navigateTo(LecturerDashboard(id: id));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid ID. Use "S123" or "L123"')),
      );
    }
  }

  void _navigateTo(Widget screen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
                 Container(
                     height: 330,
                     width: 400,
                     color: Colors.blue,
                   child: Center(
                     child: Image.asset('assets/images/logo.png',width: 200,height: 200,),
                   ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget('Login',fontSize: 28,),
                  TextWidget('Please choose your role to login.')
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 30,left: 30,top: 20),
            child: Column(
              children: [
                TextField(
                  controller: _idController,
                  decoration: const InputDecoration(
                    labelText: "Student ID *",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("LOGIN"),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// --- STUDENT DASHBOARD ---
class StudentDashboard extends StatelessWidget {
  final String id;

  const StudentDashboard({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Portal"),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.face, size: 100, color: Colors.blue),
            Text("Welcome Student: $id", style: const TextStyle(fontSize: 20)),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("Here you can see your Grades and Attendance."),
            ),
          ],
        ),
      ),
    );
  }
}

// --- LECTURER DASHBOARD ---
class LecturerDashboard extends StatelessWidget {
  final String id;

  const LecturerDashboard({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lecturer Portal"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            ),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.assignment_ind, size: 100, color: Colors.orange),
            Text("Welcome Lecturer: $id", style: const TextStyle(fontSize: 20)),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("Management Tools: Grade Students, Upload Material."),
            ),
          ],
        ),
      ),
    );
  }
}
