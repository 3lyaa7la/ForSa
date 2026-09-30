import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userData = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final String userName = userData?['name'] ?? 'زائر';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'فرصة',
              style: TextStyle(
                color: Color(0xFF086B5D),
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'ForSa',
              style: TextStyle(
                color: Color(0xFF164F50),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. الترحيب
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE9F8F5),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF087F6B).withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Color(0xFF087F6B),
                        size: 28,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'أهلاً بك، $userName',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF164F50),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'حسابك المهني مكتمل وجاهز للتحليل',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF527078),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // زر تعديل البيانات الشخصية
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/profile',
                        arguments: userData, // إرسال البيانات الحالية للتعديل
                      );
                    },
                    icon: const Icon(Icons.edit_note, size: 20),
                    label: const Text('تعديل البيانات الشخصية'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF087F6B),
                      side: const BorderSide(color: Color(0xFF087F6B)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 2. تحليل ملائمة الوظائف
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0xFFE9F8F5),
                        child: Icon(Icons.psychology_outlined, color: Color(0xFF087F6B)),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'تحليل ملائمة الوظائف',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF164F50),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'مطابقة مهاراتك ومؤهلاتك مع متطلبات السوق واستخراج الفجوات بدقة.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Color(0xFF647C82),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // زر ابدأ تحليل التوافق
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/targetJob',
                          arguments: userData, // نمرر بيانات البروفايل لصفحة التحليل
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF087F6B),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'إبدأ تحليل التوافق',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_back_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}