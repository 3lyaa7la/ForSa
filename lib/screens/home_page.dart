import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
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
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: const [
          Icon(
            Icons.menu_rounded,
            color: Color(0xFF145F5D),
            size: 32,
          ),
          SizedBox(width: 20),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE9F8F5),
                      Color(0xFFF5FAFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [

                    const Icon(
                      Icons.work_history_rounded,
                      size: 85,
                      color: Color(0xFF138A78),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'فرصتك تبدأ هنا',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF075E57),
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'اكتشف الوظائف المناسبة لمهاراتك، '
                          'وتعرف على المهارات التي تحتاج إلى تطويرها.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.6,
                        color: Color(0xFF527078),
                      ),
                    ),

                    const SizedBox(height: 25),


                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'ماذا تقدم لك فرصة؟',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF164F50),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const FeatureItem(
                icon: Icons.work_outline_rounded,
                title: 'Job Matching',
                description: 'مطابقة مهاراتك مع الوظائف المناسبة',
              ),

              const SizedBox(height: 12),

              const FeatureItem(
                icon: Icons.search_rounded,
                title: 'Skill Gap Analysis',
                description: 'اكتشف المهارات التي تحتاج إلى تطويرها',
              ),

              const SizedBox(height: 12),

              const FeatureItem(
                icon: Icons.trending_up_rounded,
                title: 'Career Recommendations',
                description: 'احصل على توصيات لمسارك المهني',
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF087F6B),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'اكتشف فرصك',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_back_rounded,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(13),
            decoration: const BoxDecoration(
              color: Color(0xFFE3F5F0),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Color(0xFF087F6B),
              size: 28,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF164F50),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF647C82),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}