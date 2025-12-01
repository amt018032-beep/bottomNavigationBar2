// home_page.dart
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1. متحكم (Controller) للحقل الأول لإدخال القيمة
  final TextEditingController _inputController = TextEditingController();

  // 2. متحكم (Controller) للحقل الثاني لعرض النتيجة
  final TextEditingController _outputController = TextEditingController();

  // 3. دالة لنسخ النص من الحقل الأول إلى الحقل الثاني
  void _printValue() {
    // نستخدم setState لتحديث الواجهة بمجرد نسخ النص
    setState(() {
      // نسخ قيمة الحقل الأول إلى الحقل الثاني
      _outputController.text = _inputController.text;
    });
  }

  @override
  void dispose() {
    // يجب التخلص من المتحكمات عند الانتهاء لتجنب تسرب الذاكرة
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const Text(
            "الصفحة الرئيسية: أدخل النص واضغط طباعة",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // الحقل الأول: لإدخال النص
          TextField(
            controller: _inputController,
            decoration: const InputDecoration(
              labelText: 'القيمة المراد طباعتها (الحقل الأول)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.edit),
            ),
          ),

          const SizedBox(height: 20),

          // الزر: لتنفيذ عملية الطباعة (النسخ)
          ElevatedButton.icon(
            onPressed: _printValue, // عند الضغط، يتم استدعاء الدالة _printValue
            icon: const Icon(Icons.print),
            label: const Text(
              "طباعة القيمة في الحقل الثاني",
              style: TextStyle(fontSize: 16),
            ),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: Colors.blueGrey,
              foregroundColor: Colors.white,
            ),
          ),

          const SizedBox(height: 30),

          const Divider(),
          const SizedBox(height: 30),

          // الحقل الثاني: لعرض القيمة المنسوخة
          TextField(
            controller: _outputController,
            readOnly: true, // يفضل جعله للقراءة فقط
            decoration: const InputDecoration(
              labelText: 'نتيجة الطباعة (الحقل الثاني)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.check_circle),
            ),
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}
