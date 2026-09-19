import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // للتحقق من صحة الإدخالات
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController educationController = TextEditingController();
  final TextEditingController yearsOfExpController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  final TextEditingController experienceInputController = TextEditingController();
  final TextEditingController courseInputController = TextEditingController();
  final TextEditingController skillInputController = TextEditingController();

  final List<String> experiences = [];
  final List<String> courses = [];
  final List<String> skills = [];

  @override
  void initState() {
    super.initState();
    _loadProfileData(); // استرجاع البيانات
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nameController.text = prefs.getString('name') ?? '';
      educationController.text = prefs.getString('education') ?? '';
      yearsOfExpController.text = prefs.getString('yearsOfExperience') ?? '';
      cityController.text = prefs.getString('city') ?? '';
      bioController.text = prefs.getString('bio') ?? '';

      experiences.clear();
      experiences.addAll(prefs.getStringList('experiences') ?? []);

      courses.clear();
      courses.addAll(prefs.getStringList('courses') ?? []);

      skills.clear();
      skills.addAll(prefs.getStringList('skills') ?? prefs.getStringList('user_skills') ?? []);
    });
  }

  // حفظ البيانات محلياً في ذاكرة الجهاز
  Future<void> _saveProfileData() async {
    if (experiences.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إضافة خبرة عملية أو مشروع واحد على الأقل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (skills.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إضافة مهارة واحدة على الأقل'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // حفظ البيانات وانتقال للواجهة الرئيسية (HomePage)
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', nameController.text.trim());
      await prefs.setString('education', educationController.text.trim());
      await prefs.setString('yearsOfExperience', yearsOfExpController.text.trim());
      await prefs.setString('city', cityController.text.trim());
      await prefs.setStringList('experiences', experiences);
      await prefs.setStringList('courses', courses);
      await prefs.setStringList('skills', skills);
      await prefs.setStringList('user_skills', skills);
      await prefs.setString('bio', bioController.text.trim());

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم حفظ المعلومات بنجاح!'),
            backgroundColor: Color(0xFF087F6B),
          ),
        );

        Navigator.pushReplacementNamed(
          context,
          '/home',
          arguments: {
            'name': nameController.text.trim(),
            'education': educationController.text.trim(),
            'yearsOfExperience': yearsOfExpController.text.trim(),
            'city': cityController.text.trim(),
            'experiences': experiences,
            'courses': courses,
            'skills': skills,
            'bio': bioController.text.trim(),
          },
        );
      }
    }
  }

  void addExperience() {
    final exp = experienceInputController.text.trim();
    if (exp.isNotEmpty) {
      setState(() {
        experiences.add(exp);
        experienceInputController.clear();
      });
    }
  }
  void removeExperience(int index) {
    setState(() {
      experiences.removeAt(index);
    });
  }

  void addCourse() {
    final course = courseInputController.text.trim();
    if (course.isNotEmpty) {
      setState(() {
        courses.add(course);
        courseInputController.clear();
      });
    }
  }
  void removeCourse(int index) {
    setState(() {
      courses.removeAt(index);
    });
  }

  void addSkill() {
    final skill = skillInputController.text.trim();
    if (skill.isNotEmpty && !skills.contains(skill)) {
      setState(() {
        skills.add(skill);
        skillInputController.clear();
      });
    }
  }
  void removeSkill(String skill) {
    setState(() {
      skills.remove(skill);
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    educationController.dispose();
    yearsOfExpController.dispose();
    cityController.dispose();
    bioController.dispose();
    experienceInputController.dispose();
    courseInputController.dispose();
    skillInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الملف المهني',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF087F6B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'إنشاء الملف المهني',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF164F50),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'أدخل معلوماتك وخبراتك لمرة واحدة فقط لتقديم تحليل موثوق ودقيق بواسطة الذكاء الاصطناعي.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Color(0xFF647C82),
                ),
              ),
              const SizedBox(height: 25),

              buildLabel('الاسم *'),
              buildFormField(
                controller: nameController,
                hint: 'أدخل اسمك',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال الاسم';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),

              buildLabel('المؤهل التعليمي والتخصص *'),
              buildFormField(
                controller: educationController,
                hint: 'مثال: بكالوريوس نظم معلومات',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال المؤهل العلمي والتخصص';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildLabel('سنوات الخبرة *'),
                        buildFormField(
                          controller: yearsOfExpController,
                          hint: 'مثال: 2',
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'يرجى التحديد';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildLabel('المدينة *'),
                        buildFormField(
                          controller: cityController,
                          hint: 'مثال: جدة',
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'يرجى إدخال المدينة';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              buildLabel('الخبرات العملية *'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: experienceInputController,
                      decoration: InputDecoration(
                        hintText: 'مثال:خبير تقني',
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
                      onSubmitted: (_) => addExperience(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 52,
                    width: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF087F6B),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(
                      onPressed: addExperience,
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // عرض قائمة الخبرات
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: experiences.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 0,
                    color: const Color(0xFFE9F8F5),
                    margin: const EdgeInsets.only(bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      dense: true,
                      title: Text(
                        experiences[index],
                        style: const TextStyle(
                          color: Color(0xFF164F50),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                        onPressed: () => removeExperience(index),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),

              buildLabel('الدورات التدريبية والشهادات'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: courseInputController,
                      decoration: InputDecoration(
                        hintText: 'مثال: دورة أساسيات إدارة المشاريع',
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
                      onSubmitted: (_) => addCourse(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 52,
                    width: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF087F6B),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(
                      onPressed: addCourse,
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // عرض قائمة الدورات
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 0,
                    color: const Color(0xFFE9F8F5),
                    margin: const EdgeInsets.only(bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      dense: true,
                      title: Text(
                        courses[index],
                        style: const TextStyle(
                          color: Color(0xFF164F50),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                        onPressed: () => removeCourse(index),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),

              buildLabel('المهارات *'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: skillInputController,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        hintText: 'مثال: إدارة الوقت, مهارات تواصل...',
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
                      onSubmitted: (_) => addSkill(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 52,
                    width: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF087F6B),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(
                      onPressed: addSkill,
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: skills.map((skill) {
                  return Chip(
                    label: Text(
                      skill,
                      textDirection: TextDirection.ltr,
                    ),
                    deleteIcon: const Icon(Icons.close, size: 16),
                    onDeleted: () => removeSkill(skill),
                    backgroundColor: const Color(0xFFE9F8F5),
                    side: BorderSide.none,
                    labelStyle: const TextStyle(
                      color: Color(0xFF164F50),
                      fontWeight: FontWeight.w600,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),

              // نبذة شخصية
              buildLabel('نبذة مختصرة (اختياري)'),
              buildFormField(
                controller: bioController,
                hint: 'اكتب نبذة مختصرة عن اهتماماتك وطموحك المهني...',
                maxLines: 3,
                validator: (value) => null,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _saveProfileData,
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
                      Icon(Icons.check_circle_outline),
                      SizedBox(width: 8),
                      Text(
                        'حفظ المعلومات',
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

  Widget buildFormField({
    required TextEditingController controller,
    required String hint,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 15,
        ),
      ),
    );
  }
}