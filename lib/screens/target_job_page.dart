import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TargetJobPage extends StatefulWidget {
  const TargetJobPage({super.key});

  @override
  State<TargetJobPage> createState() => _TargetJobPageState();
}

class _TargetJobPageState extends State<TargetJobPage> {
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController jobDescriptionController = TextEditingController();

  static const String _apiKey = 'AQ.Ab8RN6JdKduzzFebcPczKInWOi__ye5QMJuPh9nctYubAuwJmg';

  List<String> suggestedJobs = [];
  String? selectedSuggestedJob;
  bool isLoadingSuggestions = true;

  @override
  void initState() {
    super.initState();
    _fetchAISuggestedJobs();
  }

  Future<void> _fetchAISuggestedJobs() async {
    setState(() {
      isLoadingSuggestions = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final List<String> userSkills = prefs.getStringList('user_skills') ?? [];
    final String userEducation = prefs.getString('education') ?? 'غير مدخلة';
    final String userExperience = prefs.getString('experience') ?? 'غير مدخلة';

    // إذا لم تتوفر مهارات أو تعليم، لا يتم توليد اقتراحات
    if (userSkills.isEmpty && userEducation == 'غير مدخلة') {
      if (mounted) {
        setState(() {
          suggestedJobs = [];
          isLoadingSuggestions = false;
        });
      }
      return;
    }

    try {
      final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-latest:generateContent');

      final promptText = '''
بيانات البروفايل المهني للمستخدم:
- المهارات: ${userSkills.join(', ')}
- المؤهل الأكاديمي: $userEducation
- الخبرة العملية: $userExperience

بناءً على هذه البيانات الحقيقية، اقترح من 4 إلى 5 مسميات وظيفية دقيقة تناسب هذا الملف المهني باللغة الإنجليزية (Job Titles).
أخرج النتيجة بصيغة JSON فقط بهذا التنسيق:
{
  "suggestedJobs": ["Job Title 1", "Job Title 2", "Job Title 3", "Job Title 4"]
}
''';

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'X-goog-api-key': _apiKey,
        },
        body: jsonEncode({
          "systemInstruction": {
            "parts": [
              {
                "text": "أنت مساعد مهني ذكي في تطبيق (ForSa). مهمتك استخراج المسميات الوظيفية الأكثر ملاءمة لبروفايل المستخدم باللغة الإنجليزية وتمريرها في قالب JSON حصرياً بدون أي نصوص زائدة."
              }
            ]
          },
          "contents": [
            {
              "parts": [
                {"text": promptText}
              ]
            }
          ],
          "generationConfig": {
            "responseMimeType": "application/json",
            "temperature": 0.2
          }
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final String rawText = jsonResponse['candidates'][0]['content']['parts'][0]['text'];

        String cleanText = rawText
            .replaceAll('```json', '')
            .replaceAll('```', '')
            .trim();

        final parsedData = jsonDecode(cleanText);

        if (mounted) {
          setState(() {
            suggestedJobs = List<String>.from(parsedData['suggestedJobs'] ?? []);
            isLoadingSuggestions = false;
          });
        }
      } else {
        throw Exception('فشل في جلب المقترحات من الذكاء الاصطناعي');
      }
    } catch (e) {
      debugPrint('❌ Error fetching AI suggested jobs: $e');
      if (mounted) {
        setState(() {
          suggestedJobs = [];
          isLoadingSuggestions = false;
        });
      }
    }
  }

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

            if (isLoadingSuggestions) ...[
              Row(
                children: [
                  buildLabel('وظائف مقترحة لملفك المهني (AI)'),
                  const SizedBox(width: 6),
                  const Icon(Icons.auto_awesome, size: 16, color: Color(0xFF087F6B)),
                ],
              ),
              const SizedBox(height: 6),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF087F6B)),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'جاري تحليل ملفك المهني واقتراح الوظائف المناسبة...',
                      style: TextStyle(fontSize: 12, color: Color(0xFF647C82)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ] else if (suggestedJobs.isNotEmpty) ...[
              Row(
                children: [
                  buildLabel('وظائف مقترحة لملفك المهني (AI)'),
                  const SizedBox(width: 6),
                  const Icon(Icons.auto_awesome, size: 16, color: Color(0xFF087F6B)),
                ],
              ),
              const SizedBox(height: 6),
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
            ],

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

            buildLabel('الوصف الوظيفي (اختياري)'),
            TextField(
              controller: jobDescriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'انسخ والصق نص الوصف الوظيفي ومتطلبات هنا للحصول على تحليل أكثر دقة...',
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