# 🚀 تطبيق فرصة (ForSa) - المساعد المهني الذكي

**فرصة (ForSa)** هو تطبيق جوال يعتمد على الذكاء الاصطناعي لمساعدة الباحثين عن عمل على معرفة جاهزيتهم المهنية، واكتشاف المسميات الوظيفية المناسبة لمهاراتهم، وتحديد الفجوات المهارية التي يحتاجون إلى تطويرها.

بالاعتماد على نموذج **Google Gemini AI**، يقوم التطبيق بتحليل بيانات المستخدم ومهاراته مقارنةً بمتطلبات الوظائف المستهدفة، واستخراج نقاط التطابق والفجوات، وتقديم توصيات مخصصة لدورات تدريبية لتطوير المسار المهني.

---

## 📌 نبذة عن المشروع

يواجه الخريجون الجدد والباحثون عن عمل صعوبة في تقييم مدى ملاءمة مهاراتهم الحالية لمتطلبات سوق العمل أو معرفة المهارات التي ينبغي التركيز عليها أولاً.

يعمل تطبيق **فرصة** كمساعد مهني ذكي يساعد المستخدم على:
- تقييم نسبة التوافق مع الوظيفة المستهدفة.
- اكتشاف مسميات وظيفية مقترحة تناسب ملفه المهني.
- تحديد المهارات المتطابقة والمفقودة بوضوح.
- الحصول على توصيات دورات تدريبية عملية لسد الفجوات المهارية.

---

## 🎯 المشكلة التي يحلها التطبيق

1. **صعوبة التقييم الذاتي:** عدم وضوح مدى توافق مؤهلات ومهارات الباحث عن عمل مع متطلبات الوظيفة.
2. **عشوائية التعلم:** قضاء وقت في تعلم مهارات دون تحديد واضح لما يتطلبه المسار المستهدف.
3. **محدودية استكشاف البدائل الوظيفية:** صعوبة معرفة الوظائف البديلة والمناسبة للخبرات والمهارات الحالية.

---

## 👥 الفئة المستهدفة

- **الخريجون الجدد:** لاستكشاف الفرص والمسارات المناسبة لخلفيتهم الأكاديمية.
- **الباحثون عن عمل:** لتحسين جاهزيتهم المهنية ومعرفة الفجوات المطلوب سدّها.
- **المتحولون مهنياً:** لتحديد المهارات اللازمة للانتقال إلى مجال وظيفي جديد.

---

## 🔄 سير العمل وتجربة الاستخدام (User Flow)

- **إعداد الملف المهني مرة واحدة:** عند فتح التطبيق لأول مرة (دون شاشة تسجيل دخول أو رفع ملف سيرة ذاتية)، يُدخل المستخدم بياناته ومؤهلاته وخبراته ومهاراته يدوياً وتُحفظ محلياً، مع إمكانية تعديلها لاحقاً من الصفحة الرئيسية.
- **تحديد الوظيفة المستهدفة:** اختيار مسمى وظيفي مقترح بالذكاء الاصطناعي أو إدخال المسمى والوصف الوظيفي يدوياً.
- **تحليل التوافق والفجوات:** عرض نسبة التوافق، المهارات المتطابقة، المهارات المفقودة، والوظائف البديلة المناسبة.
- **خطة التطوير:** ترشيح دورات تدريبية مخصصة لتغطية المهارات المفقودة.

---

## ✨ أبرز المميزات

- 👤 **الملف المهني:** إدخال وتحديث البيانات التعليمية، الخبرات العملية، والمهارات مرة واحدة وسهولة تعديلها.
- 🤖 **مقترحات وظيفية بالذكاء الاصطناعي:** اقتراح مسميات وظيفية مناسبة بناءً على بيانات المستخدم.
- 📊 **مؤشر التوافق:** حساب نسبة التوافق بين الملف المهني ومتطلبات الوظيفة المستهدفة.
- 🎯 **تحليل الفجوة المهارية:** عرض المهارات المتطابقة والمهارات المفقودة بشكل منظم.
- 📚 **توصيات الدورات:** اقتراح دورات تدريبية تساعد على سد الفجوات المهارية.
- ⚡ **التخزين المحلي المؤقت (Caching):** حفظ النتائج محلياً عبر `SharedPreferences` لتسريع الوصول وتقليل طلبات الشبكة.
- 🌐 **دعم اللغة العربية (RTL):** واجهات متجاوبة مصممة للغة العربية من اليمين إلى اليسار.

---

## 🛠️ التقنيات المستخدمة

| الفئة | التقنيات |
|---|---|
| إطار العمل | Flutter |
| لغة البرمجة | Dart |
| الذكاء الاصطناعي | Google Gemini AI |
| الشبكة والطلبات | Dio, HTTP |
| التخزين المحلي | SharedPreferences |
| إدارة الإعدادات | flutter_dotenv |
| واجهة المستخدم | Material 3 (RTL) |

---

## 🚀 طريقة التشغيل

### المتطلبات الأساسية
- تثبيت [Flutter SDK](https://docs.flutter.dev/get-started/install) (الإصدار 3.x أو أحدث، متوافق مع Dart SDK المضمن).
- محرر أكواد مثل [Android Studio](https://developer.android.com/studio) أو Visual Studio Code.
- محاكي أندرويد أو جهاز فعلي.

### 1. نسخ المشروع
```bash
git clone https://github.com/3lyaa7la/ForSa.git
```

### 2. الانتقال إلى مجلد المشروع
```bash
cd ForSa
```

### 3. تثبيت الحزم
```bash
flutter pub get
```

### 4. إعداد متغيرات البيئة
أنشئ ملفاً باسم `.env` في المجلد الرئيسي للمشروع وأضف مفتاح Gemini API:

```env
GEMINI_API_KEY=your_api_key_here
```

**تنبيه مهم:**
- لا ترفع ملف `.env` إلى GitHub، وتأكد من استبعاده عبر `.gitignore`.
- لا تشارك مفتاح API بشكل علني.

### 5. تشغيل التطبيق
```bash
flutter run
```

---

## 🧩 التحديات والحلول

### 1. تزاحم العناصر مع النصوص الطويلة (UI Overflow)
- **التحدي:** تسببت أسماء المهارات والمسميات الوظيفية الطويلة في أخطاء `RenderFlex Overflow` داخل الواجهة.
- **الحل:** تحسين بنية التخطيط باستخدام `Expanded` وضبط اتجاه النصوص لدعم العربية (RTL) ومقاسات الشاشات المختلفة.

### 2. حدود الطلبات وتأخر الاستجابة من Gemini API
- **التحدي:** تكرار استدعاءات الواجهة البرمجية أدى إلى بطء الاستجابة وظهور أخطاء `429 Too Many Requests` أحياناً.
- **الحل:** تطبيق التخزين المؤقت المحلي عبر `SharedPreferences` لحفظ الاستجابات الناجحة واسترجاعها عند الحاجة لتقليل الطلبات المتكررة.

### 3. معالجة مخرجات JSON القادمة من الذكاء الاصطناعي
- **التحدي:** احتوت بعض استجابات النموذج على تنسيقات Markdown مما تسبب بمشاكل أثناء تحليل JSON.
- **الحل:** ضبط مخرجات JSON وتطبيق خطوات تنظيف النص ونماذج بيانات منظمة لمعالجة البيانات بثبات.

---

## 🤖 أدوات الذكاء الاصطناعي المستخدمة

- **Google Gemini AI:** مدمج في التطبيق لاقتراح المسميات الوظيفية، مطابقة المهارات مع متطلبات الوظيفة، استخراج الفجوات المهارية، وتقديم توصيات الدورات.
- **ChatGPT و Gemini Advanced:** استُخدما كأدوات مساعدة أثناء التطوير لحل مشكلات واجهات Flutter، تحسين صياغة الـ Prompts، وتنظيم نماذج البيانات.

---

## 🔐 ملاحظة أمنية

مفتاح Gemini API غير مضمن في هذا المستودع العام. ومع ذلك، فإن تضمين مفاتيح API داخل تطبيقات العميل قد يجعلها قابلة للاستخراج من النسخة المبنية، لذلك يُنصح في بيئات الإنتاج بتمرير الطلبات عبر خادم خلفي آمن (Backend) لحماية البيانات الحساسة.

---

## 📄 الرخصة

هذا المشروع متاح لأغراض تعليمية وملف الأعمال (Portfolio).

---
---

# 🚀 ForSa | فرصة
### AI-Powered Career Guidance & Skill Gap Analysis

**ForSa** is a mobile application designed to help job seekers assess their career readiness, discover suitable job roles, and identify the skills they need to develop.

By integrating Google's Gemini AI, ForSa analyzes user profile details and skills against target job requirements, highlights matching and missing skills, and provides personalized course recommendations for career growth.

---

## 📌 Project Overview

Finding the right career path can be challenging, especially for fresh graduates and job seekers who are unsure whether their current skills align with market expectations.

ForSa acts as an AI-powered career assistant that helps users:
- Evaluate compatibility with target job roles.
- Discover suitable career opportunities based on their profile.
- Identify matching skills and skill gaps.
- Receive tailored learning and course recommendations.

---

## 🎯 Problem Statement

ForSa addresses three common challenges:
1. **Lack of Self-Assessment:** Job seekers often find it difficult to measure how well their skills match job requirements.
2. **Unstructured Learning:** Users may spend time learning skills without clear alignment to their target roles.
3. **Limited Career Awareness:** Discovering alternative job titles that fit existing qualifications and skills can be difficult.

---

## 👥 Target Audience

- **Fresh Graduates:** Exploring suitable roles based on their academic background.
- **Job Seekers:** Improving career readiness and pinpointing skill gaps.
- **Career Switchers:** Identifying required skills to transition into a new field.

---

## 🔄 User Flow

- **One-Time Profile Setup:** On first launch (without a login screen or CV file upload), users enter their background, experience, and skills manually and save them locally, with the option to edit them later from the home screen.
- **Target Job Input:** Choose an AI-suggested role or enter a job title and job description manually.
- **Match & Skill Gap Analysis:** View match percentage, matching skills, missing skills, and suitable alternative roles.
- **Action Plan:** Get personalized course recommendations to address missing skills.

---

## ✨ Key Features

- 👤 **Personal Profile:** Enter and update education, experience, and skills once, and edit them anytime.
- 🤖 **AI Job Suggestions:** Discover relevant job titles tailored to the user's profile.
- 📊 **Match Score:** Measure alignment between the user's profile and target job requirements.
- 🎯 **Skill Gap Analysis:** Clearly separate matching skills from missing ones.
- 📚 **Course Recommendations:** Receive targeted course suggestions to close skill gaps.
- ⚡ **Local Caching:** Cache results locally using `SharedPreferences` for faster access and fewer network calls.
- 🌐 **Arabic & RTL Support:** Responsive UI built for a native Arabic right-to-left experience.

---

## 🛠️ Tech Stack

| Category | Technologies |
|---|---|
| Framework | Flutter |
| Programming Language | Dart |
| AI Integration | Google Gemini AI |
| Networking | Dio, HTTP |
| Local Storage | SharedPreferences |
| Environment Config | flutter_dotenv |
| UI | Material 3 (RTL) |

---

## 🚀 Getting Started

### Prerequisites
Make sure you have installed:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later, with compatible Dart SDK)
- [Android Studio](https://developer.android.com/studio) or Visual Studio Code
- An Android emulator or physical device

### 1. Clone the Repository
```bash
git clone https://github.com/3lyaa7la/ForSa.git
```

### 2. Navigate to the Project Directory
```bash
cd ForSa
```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Configure Environment Variables
Create a `.env` file in the root directory of the project and add your Gemini API key:

```env
GEMINI_API_KEY=your_api_key_here
```

**Important:**
- Never commit `.env` to GitHub; keep it ignored via `.gitignore`.
- Do not expose your API key publicly.

### 5. Run the Application
```bash
flutter run
```

---

## 🧩 Challenges & Solutions

### 1. UI Overflow with Long Text
- **Challenge:** Long skill names and job titles caused `RenderFlex Overflow` errors in the UI.
- **Solution:** Refined layout containers using `Expanded` and configured text direction for Arabic RTL across screen sizes.

### 2. Gemini API Rate Limits and Response Delays
- **Challenge:** Repeated API calls caused slower responses and occasional `429 Too Many Requests` errors.
- **Solution:** Added local caching with `SharedPreferences` to store successful responses and reuse them when appropriate, reducing redundant requests.

### 3. Handling AI-Generated JSON Responses
- **Challenge:** Model outputs occasionally included Markdown wrappers, breaking JSON decoding.
- **Solution:** Configured structured JSON outputs, added response-cleaning steps, and used typed models for reliable parsing.

---

## 🤖 AI Tools

- **Google Gemini AI:** Integrated into the app to suggest job titles, match skills against job requirements, detect skill gaps, and recommend courses.
- **ChatGPT & Gemini Advanced:** Used during development to help debug Flutter layouts, refine prompts, and structure data models.

---

## 🔐 Security Note

The Gemini API key is not included in this public repository. However, API keys embedded in client applications can potentially be extracted from compiled builds, so production deployments should route requests through a secure backend to protect sensitive credentials.

---

## 📄 License

This project is available for educational and portfolio purposes.