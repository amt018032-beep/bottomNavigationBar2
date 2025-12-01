import 'package:flutter/material.dart';

// استيراد الصفحات (لنفترض أنك ستنشئها في ملفات منفصلة أو ستضعها في هذا الملف)
import 'home_page.dart';
import 'search_page.dart';
import 'settings_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // تحديد الاتجاه الافتراضي للنصوص ليتناسب مع اللغة العربية
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  // تعريف الصفحات الأربع المطلوبة
  final List<Widget> screens = [
    const HomePage(),      // الصفحة الرئيسية (تحتوي على الحقول والزر)
    const SearchPage(),    // صفحة البحث (تحتوي على ListView)
    const SettingsPage(),  // صفحة الإعدادات
    const ProfilePage(),   // صفحة الحساب
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تكليف Bottom Navigation Bar"),
        backgroundColor: Colors.blueGrey,
      ),

      // عرض الصفحة المحددة حالياً
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed, // تثبيت شكل الأيقونات
        selectedItemColor: Colors.blueGrey,
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: Colors.white,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "الرئيسية",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "البحث",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "الإعدادات",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "الحساب",
          ),
        ],
      ),
    );
  }
}
