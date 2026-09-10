import 'package:flutter/material.dart';

void main() {
  runApp(const ForSaApp());
}

class ForSaApp extends StatelessWidget {
  const ForSaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF8FBFA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F6B),
        ),
      ),
      home: const HomePage(),
    );
  }
}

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
          padding: const EdgeInsets.symmetric(horizontal: 20),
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
                      'اكتشف الوظائف المناسبة لمهاراتك، وتعرف على المهارات التي تحتاج إلى تطويرها.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.6,
                        color: Color(0xFF527078),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'Better Skills • Bigger Opportunities',
                        textDirection: TextDirection.ltr,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF138A78),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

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

              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 600) {
                    return const Column(
                      children: [
                        FeatureCard(
                          icon: Icons.work_outline_rounded,
                          title: 'Job Matching',
                          description: 'مطابقة مهاراتك مع الوظائف',
                        ),
                        SizedBox(height: 15),
                        FeatureCard(
                          icon: Icons.search_rounded,
                          title: 'Skill Gap Analysis',
                          description: 'اكتشف مهاراتك الناقصة',
                        ),
                        SizedBox(height: 15),
                        FeatureCard(
                          icon: Icons.trending_up_rounded,
                          title: 'Career Recommendations',
                          description: 'توصيات لمسارك المهني',
                        ),
                      ],
                    );
                  }
                  else {
                    return const IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: FeatureCard(
                              icon: Icons.work_outline_rounded,
                              title: 'Job Matching',
                              description: 'مطابقة مهاراتك مع الوظائف',
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: FeatureCard(
                              icon: Icons.search_rounded,
                              title: 'Skill Gap Analysis',
                              description: 'اكتشف مهاراتك الناقصة',
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: FeatureCard(
                              icon: Icons.trending_up_rounded,
                              title: 'Career Recommendations',
                              description: 'توصيات لمسارك المهني',
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),

              const SizedBox(height: 15),

              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TrustItem(
                    icon: Icons.person_outline_rounded,
                    text: 'مستقبلك أهم',
                  ),
                  TrustItem(
                    icon: Icons.star_border_rounded,
                    text: 'فرص مميزة',
                  ),
                  TrustItem(
                    icon: Icons.security_rounded,
                    text: 'موثوق وآمن',
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF087F6B),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Column(
                  children: [
                    Text(
                      'جاهز تبدأ رحلتك المهنية؟',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'خلّ فرصة تساعدك توصل للفرصة المناسبة.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    print('Start button pressed');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF087F6B),
                    foregroundColor: Colors.white,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ابدأ الآن',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.arrow_back_rounded),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: const BoxDecoration(
              color: Color(0xFFE3F5F0),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 30,
              color: const Color(0xFF087F6B),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF164F50),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF647C82),
            ),
          ),
        ],
      ),
    );
  }
}

// Trust Item
class TrustItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const TrustItem({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          size: 30,
          color: const Color(0xFF087F6B),
        ),
        const SizedBox(height: 7),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF527078),
          ),
        ),
      ],
    );
  }
}