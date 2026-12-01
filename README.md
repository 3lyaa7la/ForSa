# 🚀 ForSa | فرصة
### AI-Powered Career Guidance & Skill Gap Analysis

**ForSa** is a mobile application designed to help job seekers understand their career readiness, discover suitable job roles, and identify the skills they need to develop.

By integrating Google's Gemini AI, ForSa analyzes users' qualifications and skills against job requirements, identifies skill gaps, and provides personalized career development recommendations.

---

## 📌 Project Overview

Finding the right career path can be challenging, especially for fresh graduates and job seekers who are unsure whether their current skills meet industry requirements.

ForSa addresses this challenge by acting as an AI-powered career assistant that helps users:

- Evaluate their compatibility with target job roles.
- Discover suitable career opportunities.
- Identify matching and missing skills.
- Receive personalized learning and course recommendations.

---

## 🎯 Problem Statement

ForSa aims to address three common challenges:

1. **Lack of Self-Assessment:** Job seekers often struggle to evaluate how well their qualifications match job requirements.
2. **Unstructured Learning:** Users may spend time learning skills without knowing which ones are actually needed.
3. **Limited Career Awareness:** Discovering alternative job titles and suitable career paths can be difficult.

---

## 👥 Target Audience

- **Fresh Graduates:** Looking for suitable career opportunities based on their academic background.
- **Job Seekers:** Wanting to improve their professional profiles and identify skill gaps.
- **Career Switchers:** Planning to transition into new career fields.

---

## ✨ Key Features

- 👤 **Personal Profile:** Manage academic background, work experience, and technical and soft skills.
- 🤖 **AI Job Suggestions:** Discover suitable job titles based on the user's qualifications and skills.
- 📊 **ATS Match Score:** Evaluate compatibility between the user's profile and job requirements.
- 🎯 **Skill Gap Analysis:** Identify matching skills and missing qualifications.
- 📚 **Course Recommendations:** Receive personalized learning suggestions to improve professional readiness.
- ⚡ **Local Caching:** Store previous results locally for faster access and reduced API requests.
- 🌐 **Arabic & RTL Support:** Designed to provide a smooth Arabic user experience.

---

## 🛠️ Tech Stack

| Category | Technologies |
|---|---|
| Framework | Flutter |
| Programming Language | Dart |
| AI Integration | Google Gemini REST API |
| Networking | Dio, HTTP |
| Local Storage | SharedPreferences |
| UI | Material 3 |
| Data Handling | JSON Models |

---

## 🚀 Getting Started

Follow these steps to run the project locally.

### Prerequisites

Make sure you have installed:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later)
- [Dart SDK](https://dart.dev/get-dart) (included with Flutter)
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

### 4. Configure the Environment Variables

The application requires a Gemini API key to access AI-powered features.

Create a file named `.env` in the root directory of the project:

```env
GEMINI_API_KEY=your_api_key_here
```

Replace `your_api_key_here` with your own Gemini API key.

**Important:**
- Never commit your `.env` file to GitHub.
- The `.env` file is excluded through `.gitignore`.
- Do not share your API key publicly.

### 5. Run the Application

```bash
flutter run
```

---

## 🧩 Challenges & Solutions

### 1. UI Overflow with Long Text

**Challenge:** Long skill names and job titles caused `RenderFlex Overflow` errors in the interface.

**Solution:** Improved the layout structure using `Expanded` and adjusted text direction to support Arabic RTL layouts and different screen sizes.

### 2. Gemini API Rate Limits and Response Delays

**Challenge:** Repeated API requests caused slower response times and occasional `429 Too Many Requests` errors.

**Solution:** Implemented local caching using `SharedPreferences` to store successful responses and retrieve them when needed, reducing unnecessary API requests.

### 3. Handling AI-Generated JSON Responses

**Challenge:** AI responses sometimes included Markdown formatting, causing errors during JSON decoding.

**Solution:** Configured JSON response formatting through Gemini's generation settings and implemented response-cleaning logic and structured data models to improve data handling.

---

## 🤖 AI Tools

### Google Gemini API
Integrated into the application to support:
- AI-based job title suggestions.
- Job requirement and skill matching.
- Skill gap identification.
- Personalized course recommendations.

### ChatGPT & Gemini Advanced
Used as development assistance tools for:
- Flutter UI debugging.
- Prompt structuring and refinement.
- Organizing data models.
- Supporting development and troubleshooting.

---

## 🔐 Security Note

The Gemini API key is not included in this public repository.

However, API keys embedded in a Flutter client application can potentially be extracted from the compiled application. For production deployment, a secure backend should handle API requests and protect sensitive credentials.

---

## 📄 License

This project is available for educational and portfolio purposes.