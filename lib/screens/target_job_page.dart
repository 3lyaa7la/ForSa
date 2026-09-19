import 'package:flutter/material.dart';

class TargetJobPage extends StatefulWidget {
  const TargetJobPage({super.key});

  @override
  State<TargetJobPage> createState() => _TargetJobPageState();
}

class _TargetJobPageState extends State<TargetJobPage> {
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController jobDescriptionController = TextEditingController();

  // خيارات سريعة للمسميات الوظيفية
  final List<String> suggestedJobs = [
    'Flutter Developer',
    'UI/UX Designer',
    'Data Analyst',
    'Information Systems Specialist',
    'Cybersecurity Analyst',
  ];

  String? selectedSuggestedJob;

  @override
  void dispose() {
    jobTitleController.dispose();
    jobDescriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // استقبال بيانات البروفايل
    final profileData = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'تحديد الوظيفة المستهدفة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF087F6B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إدخال الوظيفة المستهدفة',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF164F50),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'اكتب المسمى الوظيفي المطلوب أو الصق الوصف الوظيفي (Job Description) لبدء المطابقة واستخراج الفجوات.',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF647C82),
              ),
            ),
            const SizedBox(height: 25),

            // 1. خيارات سريعة للمسميات الوظيفية
            buildLabel('وظائف مقترحة لتجربة سريعة'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: suggestedJobs.map((job) {
                final isSelected = selectedSuggestedJob == job;
                return ChoiceChip(
                  label: Text(
                    job,
                    textDirection: TextDirection.ltr,
                  ),
                  selected: isSelected,
                  selectedColor: const Color(0xFF087F6B),
                  backgroundColor: const Color(0xFFE9F8F5),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF164F50),
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide.none,
                  onSelected: (selected) {
                    setState(() {
                      selectedSuggestedJob = selected ? job : null;
                      if (selected) {
                        jobTitleController.text = job; // تعبئة الحقل تلقائياً
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 22),

            // 2. إدخال المسمى الوظيفي
            buildLabel('المسمى الوظيفي (Job Title) *'),
            TextField(
              controller: jobTitleController,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                hintText: 'مثال: UI/UX Designer أو Supervisor',
                hintTextDirection: TextDirection.rtl,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 3. إدخال الوصف الوظيفي الكامل (اختياري)
            buildLabel('الوصف الوظيفي (اختياري)'),
            TextField(
              controller: jobDescriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'انسخ والصق نص الوصف الوظيفي والمتطلبات هنا للحصول على تحليل أكثر دقة...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(15),
              ),
            ),
            const SizedBox(height: 35),

            // 4. زر بدء المطابقة بالذكاء الاصطناعي
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (jobTitleController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('يرجى اختيار أو كتابة المسمى الوظيفي'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                    return;
                  }

                  // الانتقال
                  Navigator.pushNamed(
                    context,
                    '/jobDetails',
                    arguments: {
                      'profile': profileData,
                      'targetJob': jobTitleController.text.trim(),
                      'jobDescription': jobDescriptionController.text.trim(),
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087F6B),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.psychology_outlined),
                    SizedBox(width: 8),
                    Text(
                      'بدء المطابقة والتحليل',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Color(0xFF164F50),
        ),
      ),
    );
  }
}