import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController educationController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController skillController = TextEditingController();

  final List<String> skills = [];

  void addSkill() {
    final skill = skillController.text.trim();

    if (skill.isNotEmpty && !skills.contains(skill)) {
      setState(() {
        skills.add(skill);
        skillController.clear();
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
    experienceController.dispose();
    skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'الملف الشخصي',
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
              Row(
                children: [
                  progressStep('1', true),
                  progressLine(true),
                  progressStep('2', false),
                  progressLine(false),
                  progressStep('3', false),
                  progressLine(false),
                  progressStep('4', false),
                ],
              ),
              const SizedBox(height: 30),
              const Text(
                'ابنِ ملفك المهني',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF164F50),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'أدخل معلوماتك ومهاراتك حتى نتمكن من إيجاد الفرص المناسبة لك.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Color(0xFF647C82),
                ),
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9F8F5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.upload_file_rounded,
                      size: 40,
                      color: Color(0xFF087F6B),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Upload CV',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF164F50),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'PDF / Word',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF647C82),
                      ),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF087F6B),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'اختيار السيرة الذاتية',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              buildLabel('Full Name'),
              buildFormField(
                controller: nameController,
                hint: 'اكتب اسمك الكامل',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال الاسم الكامل';
                  }
                  if (value.trim().length < 3) {
                    return 'الاسم يجب أن يكون من 3 حروف على الأقل';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              buildLabel('Education'),
              buildFormField(
                controller: educationController,
                hint: 'مثال: Information Systems',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال المؤهل العلمي';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              buildLabel('Experience'),
              buildFormField(
                controller: experienceController,
                hint: 'مثال: Co-op Training - YANPET',
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'يرجى إدخال الخبرة أو اكتب حديث تخرج';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),
              buildLabel('Skill Tags'),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: skillController,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        hintText: 'Type a skill...',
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
                      icon: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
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
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('تم حفظ البيانات بنجاح!'),
                          backgroundColor: Color(0xFF087F6B),
                        ),
                      );

                      Navigator.pushNamed(
                        context,
                        '/targetJob',
                        arguments: {
                          'name': nameController.text,
                          'education': educationController.text,
                          'experience': experienceController.text,
                          'skills': skills,
                        },
                      );
                    }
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
                        'متابعة',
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
        textDirection: TextDirection.ltr,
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