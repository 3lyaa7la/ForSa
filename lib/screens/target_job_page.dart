import 'package:flutter/material.dart';

class TargetJobPage extends StatefulWidget {
  const TargetJobPage({super.key});

  @override
  State<TargetJobPage> createState() => _TargetJobPageState();
}

class _TargetJobPageState extends State<TargetJobPage> {
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController jobDescriptionController = TextEditingController();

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
    final profileData = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'تحديد الوظيفة',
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
            Row(
              children: [
                progressStep('1', true),
                progressLine(true),
                progressStep('2', true),
                progressLine(false),
                progressStep('3', false),
                progressLine(false),
                progressStep('4', false),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              'اختر الوظيفة المستهدفة',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF164F50),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'حدد المسمى الوظيفي الذي تطمح إليه للمقارنة بين مهاراتك ومتطلبات الوظيفة.',
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Color(0xFF647C82),
              ),
            ),

            const SizedBox(height: 25),

            buildLabel('وظائف مقترحة'),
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
                        jobTitleController.text = job;
                      }
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 22),

            buildLabel('المسمى الوظيفي (Target Job Title)'),
            TextField(
              controller: jobTitleController,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                hintText: 'e.g. System Engineer',
                hintTextDirection: TextDirection.ltr,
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

            buildLabel('الوصف الوظيفي / المتطلبات (اختياري)'),
            TextField(
              controller: jobDescriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'انسخ وانقل متطلبات الوظيفة هنا للحصول على تحليل أكثر دقة...',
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

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/jobDetails',
                    arguments: {
                      'profile': profileData,
                      'targetJob': jobTitleController.text,
                      'jobDescription': jobDescriptionController.text,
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
                    Text(
                      'تحليل التوافق والمهارات',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_back_rounded),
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

  Widget progressStep(String number, bool active) {
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? const Color(0xFF087F6B) : const Color(0xFFE5EAEA),
      ),
      child: Text(
        number,
        style: TextStyle(
          color: active ? Colors.white : const Color(0xFF647C82),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget progressLine(bool active) {
    return Expanded(
      child: Container(
        height: 2,
        color: active ? const Color(0xFF087F6B) : const Color(0xFFE5EAEA),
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