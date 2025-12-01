
// search_page.dart
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  // قائمة بعناصر وهمية لعرضها في الـ ListView
  final List<String> items = const [
    "النتيجة الأولى: تطبيق Flutter",
    "النتيجة الثانية: لغة Dart",
    "النتيجة الثالثة: تطوير تطبيقات الهاتف",
    "النتيجة الرابعة: تصميم واجهات المستخدم",
    "النتيجة الخامسة: تنفيذ الـ ListView",
    "النتيجة السادسة: مثال تكليفي",
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "صفحة البحث: عرض قائمة بالعناصر (ListView)",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        // استخدام Expanded لكي يشغل ListView باقي المساحة المتاحة
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              return Card(
                elevation: 1,
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.info, color: Colors.blueGrey),
                  title: Text(items[index]),
                  subtitle: Text("تفاصيل العنصر رقم ${index + 1}"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // يمكن إضافة إجراء عند النقر على العنصر
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('تم النقر على: ${items[index]}')),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}