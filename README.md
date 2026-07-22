# UniHive – University Community Chat App

![UniHive Logo](assets/images/uni_hieve_logo.png)

A modern, mobile-first university community chat application designed for real-time communication between students. UniHive functions like a community-based messaging platform (similar to WhatsApp or Telegram groups) tailored specifically for university students.

---

## 📋 Table of Contents

- [🚀 Project Overview](#-project-overview)
- [✨ Features](#-features)
- [🏗️ Architecture](#-architecture)
- [📂 Project Structure](#-project-structure)
- [🛠️ Tech Stack](#-tech-stack)
- [⚙️ Setup Instructions](#-setup-instructions)
- [📱 App Flow](#-app-flow)
- [☁️ Cloud Services](#-cloud-services)
- [📝 Current Progress](#-current-progress)
- [🔮 Future Plans](#-future-plans)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)

---

## 🚀 Project Overview

UniHive connects university students through dedicated campus communities. Students can select their university, join the community, and start communicating with peers in real-time. The app includes features like media sharing, voice messages, and university-specific administration tools.

### Primary Objectives
- Create a safe, university-exclusive communication platform
- Enable real-time community messaging
- Support various media types (images, voice, video)
- Provide administrative tools for campus management

---

## ✨ Features

### Core Features
- ✅ Onboarding flow for new users
- ✅ Firebase Authentication (Email/Password)
- ✅ University selection
- ✅ Real-time chat communities (Cloud Firestore)
- ✅ Media upload and management (Cloudinary)
- ✅ Voice recording and playback
- ✅ User profile management
- ✅ Admin dashboard
- ✅ Dark/Light theme support

### Upcoming Features
- 🔄 Push notifications (FCM)
- 🔄 Video messages
- 🔄 AI-powered moderation
- 🔄 Advanced analytics
- 🔄 Event management

---

## 🏗️ Architecture

The project follows a **Feature-Based MVVM (Model-View-ViewModel)** architecture, ensuring high scalability and maintainability.

### Architecture Principles
- **Modularity**: Each feature is an independent module
- **Separation of Concerns**: UI, business logic, and data layers are decoupled
- **Testability**: Each component can be tested independently
- **Scalability**: New features can be added without affecting existing code

---

## 📂 Project Structure

```
UniHieve/
├── lib/
│   ├── core/                          # Core infrastructure
│   │   ├── constants/
│   │   │   ├── app_assets.dart        # Asset paths
│   │   │   ├── app_config.dart        # Configuration constants
│   │   │   └── app_constants.dart     # App-wide constants
│   │   ├── routing/
│   │   │   ├── app_router.dart        # Navigation router
│   │   │   └── route_names.dart       # Route names
│   │   ├── services/
│   │   │   ├── cloudinary_service.dart # Cloudinary media upload
│   │   │   ├── firebase_service.dart   # Firebase initialization
│   │   │   └── voice_service.dart     # Voice recording/playback
│   │   ├── theme/
│   │   │   └── app_theme.dart         # App theming (Light/Dark)
│   │   └── utils/
│   │       ├── base_viewmodel.dart    # Base ViewModel class
│   │       ├── extensions.dart        # Dart extensions
│   │       └── validators.dart        # Form validators
│   ├── features/                      # Feature modules
│   │   ├── admin/                     # Admin dashboard
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   ├── auth/                      # Authentication
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   └── services/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       ├── screens/
│   │   │       └── widgets/
│   │   ├── chat/                      # Chat functionality
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   └── services/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   ├── models/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   ├── onboarding/                # Onboarding flow
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   ├── profile/                   # User profile
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   ├── repositories/
│   │   │   │   └── services/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   ├── shared_media/              # Media handling
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   └── repositories/
│   │   │   └── domain/
│   │   │       └── viewmodels/
│   │   ├── splash/                    # Splash screen
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   └── university/                # University selection
│   │       ├── data/
│   │       │   ├── repositories/
│   │       │   └── services/
│   │       ├── domain/
│   │       │   └── viewmodels/
│   │       ├── models/
│   │       └── presentation/
│   │           └── screens/
│   ├── firebase_options.dart          # Firebase configuration
│   └── main.dart                      # App entry point
├── server/                            # Backend server
│   └── src/
│       ├── config/
│       ├── controllers/
│       ├── middleware/
│       ├── routes/
│       ├── services/
│       └── app.js
├── assets/                            # Static assets
│   └── images/
├── android/                           # Android native code
├── ios/                               # iOS native code
├── web/                               # Web support
├── pubspec.yaml                       # Flutter dependencies
└── README.md
```

### Directory Structure Breakdown

| Directory | Purpose |
|-----------|---------|
| `lib/core/` | Shared infrastructure (theme, routing, services, utils) |
| `lib/features/` | Modular feature implementations |
| `lib/features/{feature}/data/` | Data layer (models, repositories, services) |
| `lib/features/{feature}/domain/` | Business logic (ViewModels) |
| `lib/features/{feature}/presentation/` | UI layer (screens, widgets) |
| `server/` | Node.js backend API |

---

## 🛠️ Tech Stack

### Frontend
- **Framework**: Flutter (Dart)
- **State Management**: Provider
- **UI Components**: Material Design 3
- **Fonts**: Google Fonts (Poppins)

### Backend & Cloud Services
- **Authentication**: Firebase Auth
- **Database**: Cloud Firestore (Realtime)
- **Media Storage**: Cloudinary
- **Push Notifications**: Firebase Cloud Messaging (FCM) - Planned
- **Backend API**: Node.js + Express

### Packages & Dependencies

| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `firebase_core` | Firebase initialization |
| `firebase_auth` | User authentication |
| `cloud_firestore` | Realtime database |
| `cloudinary_public` | Media uploads |
| `image_picker` | Image selection |
| `file_picker` | File selection |
| `record` | Audio recording |
| `audioplayers` | Audio playback |
| `path_provider` | File system access |
| `shared_preferences` | Local storage |
| `http` | HTTP requests |
| `intl` | Internationalization |
| `logger` | Logging |

---

## ⚙️ Setup Instructions

### Prerequisites
- Flutter SDK (>=3.9.2)
- Dart SDK
- Android Studio / VS Code
- Firebase Account
- Cloudinary Account

### Step 1: Clone the repository
```bash
git clone https://github.com/your-username/uni-hive.git
cd uni-hive
```

### Step 2: Install Flutter dependencies
```bash
flutter pub get
```

### Step 3: Firebase Setup
1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add Android/iOS/Web apps to your project
3. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
4. Enable Email/Password authentication in Firebase Console
5. Enable Cloud Firestore
6. Configure Firestore security rules

### Step 4: Cloudinary Setup
1. Create a Cloudinary account at [cloudinary.com](https://cloudinary.com)
2. Create an unsigned upload preset
3. Update `lib/core/constants/app_config.dart` with your Cloudinary credentials

### Step 5: Server Setup (Optional)
1. Navigate to the server directory:
```bash
cd server
```
2. Install dependencies:
```bash
npm install
```
3. Copy the example environment file and fill in your values:
```bash
cp .env.example .env
```
4. Edit `.env` and add your actual `GEMINI_API_KEY` (get it from [Google AI Studio](https://aistudio.google.com/))
5. Download your Firebase Admin service account JSON file from the Firebase Console:
   - Go to Project Settings → Service Accounts → Generate New Private Key
   - Save it as `serviceAccount.json` in the `server/` directory (this file is already in `.gitignore` and won't be committed)
6. Start the server:
```bash
npm start
```

### Step 6: Run the app
```bash
flutter run
```

---

## 🚀 How to Use UniHive for Your Own University Community

UniHive is designed to be easily adaptable for your own university or community. Here's how to set it up for your needs:

### 1. Customize Cloudinary Configuration
- Update `lib/core/constants/app_config.dart` with your own Cloudinary Cloud Name and unsigned upload preset
- This ensures all media uploads go to your own Cloudinary account

### 2. Configure Firebase
- Create your own Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
- Set up Firestore with appropriate security rules
- Configure Firebase Auth (Email/Password, or other providers if you want)
- Add your Android/iOS/Web apps and download the configuration files

### 3. Set Up Your University Data
- Populate the `universities` collection in Firestore with your university information
- Each university document should include: `name`, `id`, `memberCount`, etc.

### 4. Customize the App Theme (Optional)
- Modify `lib/core/theme/app_theme.dart` to match your university's colors and branding
- Update the Google Fonts if you want to use a different typography

### 5. Deploy the Backend Server (Optional)
- Deploy the Node.js server to your preferred hosting platform (Vercel, Railway, AWS, etc.)
- Make sure to set the environment variables (including GEMINI_API_KEY) in your hosting platform's dashboard
- Add your Firebase Admin service account to the server

### 6. Launch Your Community!
- Invite students to sign up
- Start engaging in real-time conversations!

UniHive's modular architecture makes it easy to add new features or modify existing ones to fit your community's specific needs!

---

## 📱 App Flow

```
Splash Screen 
    ↓
Onboarding (4 Screens) 
    ↓
Authentication (Login / Signup) 
    ↓
University Selection 
    ↓
Community Chat 
    ↓
Profile / Admin Dashboard
```

---

## ☁️ Cloud Services

### Cloudinary Configuration
UniHive uses Cloudinary for media hosting.
- **Cloud Name**: Your Cloudinary cloud name
- **Upload Preset**: Unsigned preset for client-side uploads

### Firebase Collections
| Collection | Purpose |
|------------|---------|
| `users` | User profiles |
| `universities` | University information |
| `communities` | Community groups |
| `messages` | Chat messages |

---

## 📝 Current Progress: Phase 1 Complete

- [x] Project architecture and folder structure
- [x] Core layers (routing, theme, constants, services)
- [x] Firebase integration (Auth, Firestore)
- [x] Cloudinary integration
- [x] MVVM base classes
- [x] Onboarding screens
- [x] Authentication screens
- [x] University selection
- [x] Chat screen structure
- [x] Media upload system
- [x] Voice recording/playback
- [x] Profile and admin dashboards

---

## 🔮 Future Plans

- AI-powered chat moderation
- Video calling support
- Push notifications (FCM)
- Advanced user analytics
- Event management system
- Community polls and surveys
- File sharing (PDFs, documents)
- Mentorship matching

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

## 📧 Contact

For questions or feedback, please reach out.

---

**Made with ❤️ for university students**
