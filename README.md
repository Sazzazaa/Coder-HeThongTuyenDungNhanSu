# 🚀 ITJobHub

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
- **Comprehensive Profile**: Complete professional profile with all career details
- **Profile Photo Upload**: Upload and update profile avatar from gallery
- **Social Links**: GitHub, LinkedIn, and portfolio website integration
- **Skills Management**: Add, edit, and remove technical skills with visual tags
- **Project Showcase**: Display experience projects with technologies, duration, and links
- **Work Preferences**: Specify desired salary and work location (Remote/Onsite/Hybrid)
- **CV Upload & Parsing**: AI-powered CV parsing to auto-fill profile data
- **CV Manager**: Upload multiple versions of your CV
- **Edit from Multiple Places**: Update profile from profile page or settings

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
- **Navigation**: GoRouter 14.6+
- **Local Storage**: SharedPreferences, Hive
- **Image Handling**: image_picker 1.1+
- **URL Launching**: url_launcher 6.3+
- **Utilities**: uuid 4.5+ (ID generation), equatable 2.0+ (value comparison)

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
│   │   ├── screens/     # Job search, Applications, Interviews, Profile
│   │   │   ├── candidate_profile_screen.dart    # Main profile with all sections
│   │   │   ├── edit_profile_screen.dart         # Comprehensive profile editor
│   │   │   ├── projects_screen.dart             # Project management
│   │   │   └── add_edit_project_screen.dart     # Add/Edit project form
│   │   └── widgets/     # Candidate-specific widgets
│   ├── employer/        # Employer-specific features
│   │   └── screens/     # Job posting, Applications, Candidate search
│   └── shared/          # Shared features
│       └── screens/     # Chat, Notifications, Reviews, Forum, Badges, Settings
├── models/              # Data models
│   ├── candidate_model.dart           # Candidate with WorkLocation enum
│   └── experience_project_model.dart  # Project experience model
├── services/            # Business logic and API calls
├── widgets/             # Reusable widgets
│   └── common/
│       └── social_link_button.dart        # GitHub/LinkedIn buttons
└── main.dart           # App entry point
```

## 📱 Key Screens

### Candidate Profile System

#### **Candidate Profile Screen**
The main profile screen displaying:
- **Profile Header**: Avatar with camera upload, name, email, contact info
- **Social Links**: GitHub, LinkedIn, Portfolio buttons with external link opening
- **Action Buttons**: Edit Profile, Manage CV side-by-side
- **Activity Overview**: Quick stats for applications, interviews, saved jobs, reviews
- **Skills Section**: Visual skill tags with add/remove functionality
- **Experience Projects**: Project cards with tech stacks and durations (shows top 3)
- **Work Preferences**: Desired salary and work location display
- **Badges & Rankings**: Achievement badges and points system

#### **Edit Profile Screen**
Comprehensive profile editing with sections:
- **Basic Information**: Name, email, phone, location with validation
- **Social Links**: GitHub, LinkedIn, Portfolio URL inputs
- **Skills Management**: Dynamic skill chip system with add/remove
- **Work Preferences**: 
  - Desired salary input (USD/year)
  - Work location selection (Remote/Onsite/Hybrid radio buttons)
- **Form Validation**: Required fields, email validation, minimum lengths
- **Auto-save**: Returns updated data to profile on save

#### **Projects Management Screen**
Full CRUD interface for experience projects:
- **Project List**: Card-based list with edit/delete actions
- **Empty State**: Beautiful placeholder for first-time users
- **Floating Action Button**: Quick access to add new project
- **Project Cards Display**:
  - Project name and role
  - Duration with "Present" support
  - Description with ellipsis
  - Technology tags (shows first 4 + counter)
  - Edit and delete icons
- **Confirmation Dialog**: Prevents accidental deletions

#### **Add/Edit Project Screen**
Detailed project form:
- **Project Details**: Name, role, description (min 50 chars)
- **Duration Section**: 
  - Start/End date inputs (YYYY-MM format)
  - "Currently working" checkbox
- **Technologies**: Dynamic tag management
- **Project URL**: Optional GitHub/portfolio link
- **Validation**: Required fields and minimum description length
- **UUID Generation**: Automatic unique ID for new projects

### Settings Screen Integration
- **Edit Profile Option**: Direct navigation to comprehensive edit screen
- **Change Password**: Secure password update flow
- **Preferences**: Notifications, dark mode, language selection
- **Account Management**: Logout and account deletion options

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
- ✅ **Comprehensive Profile Management**
  - ✅ Profile photo upload with image picker
  - ✅ Basic info editing (name, email, phone, location)
  - ✅ Social links (GitHub, LinkedIn, Portfolio)
  - ✅ Skills management (add/remove with chips)
  - ✅ Work preferences (desired salary, work location)
  - ✅ Edit profile from Settings or Profile page
- ✅ **Project Management System**
  - ✅ Add, edit, delete experience projects
  - ✅ Project details (name, role, description, duration)
  - ✅ Technology tags for each project
  - ✅ Project URL linking
  - ✅ "Currently working" project tracking
- ✅ CV upload and parsing UI
- ✅ Reviews system (Company & Candidate reviews)
- ✅ Forum/Community system (Posts, Comments, Discussions)
- ✅ Badges & Rankings system (Achievements, Leaderboards)
- ✅ Messaging interface
- ✅ Notifications center

### ⚠️ In Progress
- 🔄 Backend API integration for profile data persistence
- 🔄 Image upload to cloud storage (Firebase/AWS S3)
- 🔄 Real-time messaging functionality
- 🔄 Push notifications setup
- 🔄 Advanced analytics
- 🔄 State management integration (Riverpod) for profile data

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

- **Backend integration pending** - Profile, projects, and image uploads currently use local/mock data
- **Image upload** - Photos stored locally; cloud storage integration pending
- **State management** - Profile data not yet persisted across app restarts
- Some TODO items in code need completion
- Real-time features not yet functional
- Push notifications not configured
