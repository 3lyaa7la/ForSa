import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class JobDetailsPage extends StatefulWidget {
  const JobDetailsPage({super.key});

  @override
  State<JobDetailsPage> createState() => _JobDetailsPageState();
}

class _JobDetailsPageState extends State<JobDetailsPage> {
  static final String _apiKey =
      dotenv.env['GEMINI_API_KEY'] ?? '';

  bool isLoading = true;
  String? errorMessage;

  int matchPercentage = 0;
  double matchScore = 0.0;
  List<String> matchedSkills = [];
  List<String> missingSkills = [];
  List<String> suggestedJobTitles = [];
  List<Map<String, String>> recommendations = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      analyzeSkillsWithGemini();
    });
  }

  Future<void> analyzeSkillsWithGemini() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final prefs = await SharedPreferences.getInstance();

    final List<String> userSkills = prefs.getStringList('user_skills') ?? [];
    final String targetJob = args?['targetJob'] ?? prefs.getString('target_job') ?? '';
    final String jobDescription = args?['jobDescription'] ?? prefs.getString('job_description') ?? '';
    final String userExperience = prefs.getString('experience') ?? 'غير مدخلة';
    final String userEducation = prefs.getString('education') ?? 'غير مدخلة';

    // التحقق من تعبئة البيانات الأساسية
    if (userSkills.isEmpty || targetJob.isEmpty) {
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'لم تقم بتعبئة بياناتك ومهاراتك في الملف الشخصي بعد.\nيرجى حفظ البيانات من صفحة المعلومات أولاً.';
        });
      }
      return;
    }

    // التحقق من وجود تحليل حقيقي سابق محفوظ لهذه الوظيفة
    final String cacheKey = 'real_analysis_${targetJob}_${userSkills.join('_')}';
    final String? cachedJson = prefs.getString(cacheKey);

    if (cachedJson != null && cachedJson.isNotEmpty) {
      try {
        final parsedData = jsonDecode(cachedJson);
        _applyParsedData(parsedData);
        return;
      } catch (_) {
        // في حال فشل فك التشفير يُكمل للطلب الجديد
      }
    }

    final String jobDescText = jobDescription.trim().isEmpty
        ? 'تحليل المتطلبات العامة لوظيفة $targetJob'
        : jobDescription;

    final String userSkillsText = userSkills.join(', ');

    try {
      final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-3.6-flash:generateContent');

      final promptText = '''
البيانات الشخصية والمهنية للمستخدم:
- الوظيفة المستهدفة: $targetJob
- وصف/متطلبات الوظيفة: $jobDescText
- مهارات المستخدم الحالية: $userSkillsText
- الخبرة العملية: $userExperience
- المؤهل الأكاديمي: $userEducation

قم بتحليل مدى توافق هذه البيانات الحقيقية مع متطلبات الوظيفة المستهدفة بدقة عالية، وأخرج النتيجة بصيغة JSON حصرية وبالتنسيق التالي:
{
  "matchPercentage": 75,
  "matchedSkills": ["مهارة 1", "مهارة 2"],
  "missingSkills": ["مهارة مفقودة 1", "مهارة مفقودة 2"],
  "suggestedJobTitles": ["مسمى وظيفي مقترح 1", "مسمى وظيفي مقترح 2"],
  "recommendations": [
    {
      "title": "اسم الدورة التدريبية أو التوصية",
      "subtitle": "وصف مختصر للهدف والمنصة المقترحة (مثل Coursera, Udemy, منصة السطر)"
    }
  ]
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
                "text": '''أنت مستشار مهني خبير ونظام ATS دقيق للغاية لتطبيق "فرصة" (ForSa).
مهمتك هي قياس نسبة التوافق المهني واستخراج التحليلات بناءً على البيانات المدخلة فقط.

تعليمات وموجهات التحليل:
1. "matchedSkills": استخرج فقط المهارات الموجودة فعلياً في قائمة مهارات المستخدم والتي ترتبط بمتطلبات الوظيفة المستهدفة أو تخدمها.
2. "missingSkills": حدد المهارات التقنية والناعمة الأساسية المطلوبة للوظيفة المستهدفة والتي يفتقر إليها المستخدم بناءً على المهارات والخبرات المذكورة.
3. "matchPercentage": احسب نسبة مئوية واقعية (من 0 إلى 100) تعكس التوافق الحقيقي بين المؤهلات والمهارات والخبرات وبين متطلبات الوظيفة.
4. "suggestedJobTitles": اقترح 2 إلى 3 مسميات وظيفية بديلة تتناسب تماماً مع المهارات الحالية والمؤهل الأكاديمي للمستخدم.
5. "recommendations": قدم توصيات ودورات تدريبية عمليّة وعالية الجودة لسد الفجوة في المهارات المفقودة (missingSkills) مع ذكر المنصة المقترحة.
6. يجب أن تكون جميع المخرجات باللغة العربية وفي قالب JSON دقيق دون أي نصوص إضافية أو مقدمات.'''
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
      ).timeout(const Duration(seconds: 45));

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final String rawText = jsonResponse['candidates'][0]['content']['parts'][0]['text'];

        String cleanText = rawText
            .replaceAll('```json', '')
            .replaceAll('```', '')
            .trim();

        final parsedData = jsonDecode(cleanText);

        // 💾 حفظ التحليل الحقيقي الناجح فقط في الكاش
        await prefs.setString(cacheKey, cleanText);

        _applyParsedData(parsedData);
      } else if (response.statusCode == 429) {
        if (mounted) {
          setState(() {
            isLoading = false;
            errorMessage = 'تجاوزت حد الطلبات المسموح به مؤقتاً (Too Many Requests).\nيرجى الانتظار 15 إلى 20 ثانية ثم الضغط على "إعادة المحاولة".';
          });
        }
      } else if (response.statusCode == 503) {
        if (mounted) {
          setState(() {
            isLoading = false;
            errorMessage = 'سيرفر Gemini يعاني من ضغط مؤقت (High Demand).\nيرجى الانتظار القليل ثم إعادة المحاولة.';
          });
        }
      } else {
        if (mounted) {
          setState(() {
            isLoading = false;
            errorMessage = 'خطأ من السيرفر (${response.statusCode}):\n${response.body}';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'فشل الاتصال بالذكاء الاصطناعي:\n$e';
        });
      }
    }
  }

  void _applyParsedData(Map<String, dynamic> parsedData) {
    if (!mounted) return;
    setState(() {
      matchPercentage = (parsedData['matchPercentage'] as num?)?.toInt() ?? 0;
      matchScore = (matchPercentage / 100).clamp(0.0, 1.0);
      matchedSkills = List<String>.from(parsedData['matchedSkills'] ?? []);
      missingSkills = List<String>.from(parsedData['missingSkills'] ?? []);
      suggestedJobTitles = List<String>.from(parsedData['suggestedJobTitles'] ?? []);
      recommendations = (parsedData['recommendations'] as List?)
          ?.map((item) => {
        'title': item['title'].toString(),
        'subtitle': item['subtitle'].toString(),
      })
          .toList() ??
          [];
      isLoading = false;
      errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final targetJob = args?['targetJob'] as String? ?? 'الوظيفة المستهدفة';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F9),
      appBar: AppBar(
        title: const Text('تحليل التوافق المهني (AI)', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF087F6B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF087F6B)),
            SizedBox(height: 20),
            Text(
              'جاري تحليل بياناتك الحقيقية بواسطة Gemini AI...',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF164F50)),
            ),
          ],
        ),
      )
          : errorMessage != null
          ? Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 60),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8C4A00),
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: analyzeSkillsWithGemini,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('إعادة المحاولة الآن'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087F6B),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // نسبة التوافق
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 100,
                        height: 100,
                        child: CircularProgressIndicator(
                          value: matchScore,
                          strokeWidth: 9,
                          backgroundColor: const Color(0xFFE5EAEA),
                          color: const Color(0xFF087F6B),
                        ),
                      ),
                      Text(
                        '$matchPercentage%',
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF087F6B)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('نسبة التوافق مع $targetJob', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF164F50))),
                  const SizedBox(height: 6),
                  const Text('تحليل ذكي بناءً على البيانات والمهارات التي أدخلتها.', style: TextStyle(color: Color(0xFF647C82), fontSize: 13), textAlign: TextAlign.center),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // الوظائف المقترحة البديلة
            if (suggestedJobTitles.isNotEmpty) ...[
              buildSectionTitle('وظائف بديلة تناسب مهاراتك الحالية'),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: suggestedJobTitles.map((job) => Chip(
                  label: Text(job, style: const TextStyle(color: Color(0xFF087F6B), fontWeight: FontWeight.bold)),
                  backgroundColor: const Color(0xFFE9F8F5),
                  side: BorderSide.none,
                )).toList(),
              ),
              const SizedBox(height: 25),
            ],

            // المهارات المتطابقة
            buildSectionTitle('المهارات المتطابقة المكتشفة (${matchedSkills.length})'),
            const SizedBox(height: 10),
            if (matchedSkills.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('لم يتم العثور على مهارات متطابقة في البروفايل المدخل.', style: TextStyle(color: Colors.grey, fontSize: 13)),
              )
            else
              ...matchedSkills.map((skill) => _buildSkillTile(skill, true)),

            const SizedBox(height: 20),

            // المهارات المطلوبة
            buildSectionTitle('المهارات المفقودة للوظيفة (${missingSkills.length})'),
            const SizedBox(height: 10),
            if (missingSkills.isEmpty)
              const Text('ممتاز! يملك البروفايل معظم المهارات الأساسية للوظيفة.', style: TextStyle(color: Color(0xFF087F6B), fontSize: 13))
            else
              ...missingSkills.map((skill) => _buildSkillTile(skill, false)),

            const SizedBox(height: 25),

            // التوصيات
            if (recommendations.isNotEmpty) ...[
              buildSectionTitle('توصيات مخصصة لتطوير مهاراتك'),
              const SizedBox(height: 12),
              ...recommendations.map((rec) => _buildCourseCard(rec['title'] ?? '', rec['subtitle'] ?? '', Icons.school_rounded)),
            ],

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087F6B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text('العودة للرئيسية', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF164F50)));
  }

  Widget _buildSkillTile(String title, bool isMatched) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Icon(
            isMatched ? Icons.check_circle_rounded : Icons.warning_rounded,
            color: isMatched ? const Color(0xFF087F6B) : Colors.orange,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Color(0xFF164F50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(String title, String subtitle, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFE9F8F5), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFF087F6B), size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF164F50))),
                const SizedBox(height: 3),
                Text(subtitle, style: const TextStyle(color: Color(0xFF647C82), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}