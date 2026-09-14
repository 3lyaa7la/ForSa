import 'package:flutter/material.dart';

class JobDetailsPage extends StatelessWidget {
  const JobDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final profile = args?['profile'] as Map<String, dynamic>?;
    final targetJob = args?['targetJob'] as String? ?? 'الوظيفة المستهدفة';
    final userSkills = (profile?['skills'] as List<String>?) ?? [];

    final requiredSkills = ['Flutter', 'Dart', 'State Management', 'REST API', 'Git'];

    final matchedSkills = userSkills.where((s) => requiredSkills.contains(s)).toList();
    final missingSkills = requiredSkills.where((s) => !userSkills.contains(s)).toList();

    final double matchScore = requiredSkills.isNotEmpty
        ? (matchedSkills.length / requiredSkills.length).clamp(0.2, 1.0)
        : 0.5;
    final int matchPercentage = (matchScore * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'نتيجة التحليل',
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
                progressLine(true),
                progressStep('3', true),
                progressLine(true),
                progressStep('4', true),
              ],
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                  )
                ],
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
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF087F6B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'نسبة التوافق مع $targetJob',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF164F50),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'تم تحليل مهاراتك الحالية ومقارنتها بسوق العمل.',
                    style: TextStyle(
                      color: Color(0xFF647C82),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            buildSectionTitle('المهارات المتطابقة (${matchedSkills.length})'),
            const SizedBox(height: 10),
            if (matchedSkills.isEmpty)
              const Text('لم نجد مهارات متطابقة مع متطلبات الوظيفة الأساسية.', style: TextStyle(color: Colors.grey))
            else
              ...matchedSkills.map((skill) => _buildSkillTile(skill, true)),

            const SizedBox(height: 20),

            buildSectionTitle('المهارات المطلوب تطويرها (${missingSkills.length})'),
            const SizedBox(height: 10),
            if (missingSkills.isEmpty)
              const Text('رائع! تمتلك كافة المهارات الأساسية المطلوبة.', style: TextStyle(color: Colors.grey))
            else
              ...missingSkills.map((skill) => _buildSkillTile(skill, false)),

            const SizedBox(height: 25),

            buildSectionTitle('توصيات ودورات سد الفجوات'),
            const SizedBox(height: 12),

            _buildCourseCard(
              'دورات مخصصة في Muted Skills',
              'منصة Coursera / Udemy',
              Icons.school_rounded,
            ),
            _buildCourseCard(
              'تطوير مشاريع عمليه وحفظها في GitHub',
              'تحسين السيرة الذاتية',
              Icons.code_rounded,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087F6B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'العودة للرئيسية',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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

  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xFF164F50),
      ),
    );
  }

  Widget _buildSkillTile(String title, bool isMatched) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            isMatched ? Icons.check_circle_rounded : Icons.warning_rounded,
            color: isMatched ? const Color(0xFF087F6B) : Colors.orange,
            size: 20,
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color(0xFF164F50),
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
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE9F8F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF087F6B), size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF164F50),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(color: Color(0xFF647C82), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}