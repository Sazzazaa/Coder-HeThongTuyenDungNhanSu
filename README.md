# 🚀 IT Job Finder

A comprehensive Flutter mobile application connecting IT professionals with their dream jobs. Built with modern architecture and best practices.

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 📱 About

IT Job Finder is a mobile platform designed to streamline the job search and recruitment process in the IT industry. The app features two distinct user roles (Candidates and Employers) with tailored experiences for each.

## ✨ Key Features

### 👤 For Candidates

#### 🔍 **Job Search & Discovery**
- **Advanced Search**: Filter jobs by skills, location, salary, contract type (full-time, part-time, freelance)
- **AI-Powered Recommendations**: Get personalized job suggestions based on your profile with match percentage
- **Saved Jobs**: Bookmark interesting positions for later review
- **Smart Filters**: Quick filters for remote work, experience level, and more

#### 📄 **Profile & CV Management**
- **Comprehensive Profile**: Skills, experience, education, and portfolio
- **CV Upload & Parsing**: AI-powered CV parsing to auto-fill profile data
- **CV Manager**: Upload multiple versions of your CV
- **Skill Tags**: Showcase your technical skills with visual tags

#### 💼 **Application Management**
- **One-Click Apply**: Quick application using your existing profile
- **Application Tracking**: Monitor all applications in one place with status updates
- **Application History**: View complete timeline of each application

#### 📅 **Interview Scheduling**
- **Smart Scheduling**: Interactive calendar for interview management
- **Interview Preparation**: View company details and job requirements
- **Time Slot Selection**: Choose convenient interview times
- **Interview History**: Track all past and upcoming interviews

#### ⭐ **Reviews & Ratings**
- **Company Reviews**: Read and write reviews about companies
- **Interview Experience**: Share your interview experiences
- **Salary Transparency**: View salary information shared by others
- **Work Culture Insights**: Learn about company culture before applying

#### 💬 **Community & Engagement**
- **Forum System**: Discuss IT trends, share knowledge, ask questions
- **Post Creation**: Share articles, tips, and experiences
- **Comments & Discussions**: Engage with the community
- **Trending Topics**: Discover popular discussions
- **Saved Posts**: Bookmark valuable content

#### 🏆 **Badges & Rankings**
- **Achievement System**: Earn badges for various activities
- **Leaderboard**: Compete with other candidates
- **Points System**: Gain points for profile completion, applications, community participation
- **Badge Categories**: Profile, Job Search, Interviews, Community, Skills, Achievements
- **Tier System**: Bronze, Silver, Gold, Platinum, Diamond badges

#### 💬 **Messaging**
- **Real-time Chat**: Direct messaging with employers
- **Message History**: View all conversations
- **Notifications**: Never miss a message

### 🏢 For Employers

#### 📝 **Job Management**
- **Post Jobs**: Create detailed job postings with requirements
- **Manage Listings**: Edit, pause, or close job postings
- **Job Analytics**: View application statistics for each posting

#### 👥 **Candidate Management**
- **Application Review**: Browse and filter candidate applications
- **Candidate Search**: AI-powered semantic search to find ideal candidates
- **Match Scoring**: See candidate-job fit percentage
- **Applicant Tracking**: Organize candidates by status (pending, reviewing, interview, approved, rejected)

#### 📅 **Interview Management**
- **Schedule Interviews**: Send interview invitations to candidates
- **Calendar Integration**: Manage interview schedules
- **Interview Tracking**: Monitor interview outcomes

#### ⭐ **Candidate Reviews**
- **Post-Interview Reviews**: Rate and review candidates
- **Feedback System**: Provide constructive feedback
- **Review History**: Access past reviews

#### 💬 **Communication**
- **Direct Messaging**: Chat with candidates
- **Bulk Messaging**: Contact multiple candidates
- **Message Templates**: Use pre-written messages

### 🔔 **Notifications** (Both Roles)
- **Real-time Updates**: Instant notifications for important events
- **Customizable Alerts**: Choose what you want to be notified about
- **Push Notifications**: Stay informed even when app is closed
- **Notification Center**: View all notifications in one place

### 🔐 **Authentication & Security**
- **Multi-Provider Auth**: Email, Google, GitHub, LinkedIn
- **Secure Login**: JWT-based authentication
- **Role-Based Access**: Separate interfaces for candidates and employers
- **Account Verification**: Email/OTP verification
- **Data Protection**: GDPR-compliant data handling

## 🏗 Technical Architecture

### Technology Stack

#### Frontend
- **Framework**: Flutter 3.0+
- **Language**: Dart 3.0+
- **State Management**: Provider / Riverpod (planned)
- **Navigation**: GoRouter / Navigator 2.0
- **Local Storage**: SharedPreferences / Hive

#### Backend Integration (Planned)
- **API**: RESTful API with NestJS
- **Real-time**: WebSocket (Socket.IO)
- **Database**: MongoDB
- **Authentication**: JWT + Firebase Auth
- **File Storage**: Firebase Storage / AWS S3

#### AI Features
- **CV Parsing**: LLM-based extraction (OpenAI/Gemini)
- **Job Matching**: Semantic similarity algorithms
- **Candidate Search**: Natural language query processing

### Project Structure

```
lib/
├── core/
│   ├── constants/        # App-wide constants
│   ├── theme/           # Theme and styling
│   └── utils/           # Utility functions
├── features/
│   ├── auth/            # Authentication
│   │   └── screens/     # Login, Register, Role Selection
│   ├── candidate/       # Candidate-specific features
│   │   └── screens/     # Job search, Applications, Interviews, Profile
│   ├── employer/        # Employer-specific features
│   │   └── screens/     # Job posting, Applications, Candidate search
│   └── shared/          # Shared features
│       └── screens/     # Chat, Notifications, Reviews, Forum, Badges
├── models/              # Data models
├── services/            # Business logic and API calls
├── widgets/             # Reusable widgets
└── main.dart           # App entry point
```

### Design System

#### Colors
- **Primary**: `#2196F3` (Blue 500)
- **Accent**: `#26C6DA` (Cyan 400)
- **Success**: `#4CAF50` (Green 500)
- **Warning**: `#FF9800` (Orange 500)
- **Error**: `#F44336` (Red 500)

#### Typography
- Display: 24-32px, Bold
- Headline: 18-22px, Semi-Bold
- Body: 14-16px, Regular
- Label: 12-14px, Medium

#### Spacing
- XS: 4px, S: 8px, M: 16px, L: 24px, XL: 32px

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / Xcode (for mobile development)
- Git

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd it_job_finder
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure environment**
```bash
# Create .env file (if needed)
cp .env.example .env
# Add your API keys and configuration
```

4. **Run the app**
```bash
# Run on connected device
flutter run

# Run on specific device
flutter run -d <device-id>

# Run in debug mode
flutter run --debug

# Run in release mode
flutter run --release
```

### Build

#### Android
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# App Bundle (for Play Store)
flutter build appbundle --release
```

#### iOS
```bash
# Debug
flutter build ios --debug

# Release
flutter build ios --release
```

## 📊 Current Status

### ✅ Completed Features (Frontend)
- ✅ Authentication system (Login, Register, Role Selection)
- ✅ Job board with search and filters
- ✅ Job details and application flow
- ✅ Application management for both roles
- ✅ Interview scheduling system
- ✅ Complete interview management flow
- ✅ Profile management (view, edit)
- ✅ CV upload and parsing UI
- ✅ Reviews system (Company & Candidate reviews)
- ✅ Forum/Community system (Posts, Comments, Discussions)
- ✅ Badges & Rankings system (Achievements, Leaderboards)
- ✅ Messaging interface
- ✅ Notifications center

### ⚠️ In Progress
- 🔄 Backend API integration
- 🔄 Real-time messaging functionality
- 🔄 Push notifications setup
- 🔄 Advanced analytics

### 📝 Planned Features
- 🔜 AI-powered candidate search chat
- 🔜 CV improvement suggestions
- 🔜 Video interview integration
- 🔜 Salary calculator
- 🔜 Career path recommendations
- 🔜 Skills assessment quizzes
- 🔜 Payment integration (premium features)

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/widget_test.dart
```

## 🐛 Known Issues

- Backend integration pending - currently using mock data
- Some TODO items in code need completion
- Real-time features not yet functional
- Push notifications not configured

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Team

- Developer: [Your Name]
- Project Type: Academic / Personal Project

## 📞 Contact

For questions or feedback, please contact:
- Email: [your-email@example.com]
- GitHub: [your-github-profile]

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- The open-source community for various packages used in this project
- All contributors and supporters

---

**Note**: This is an ongoing project. Features and documentation are continuously being updated.

**Last Updated**: January 2025
