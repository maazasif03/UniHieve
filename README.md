# 🎓 UniHive — University Community Chat App

<p align="center">
  <img src="assets/images/uni_hieve_logo.png" alt="UniHive Logo" width="120"/>
</p>

<h3 align="center">
  A Modern University Community Platform Built with Flutter
</h3>

<p align="center">
  Connect. Communicate. Belong.
</p>

<p align="center">
  UniHive is a university-focused community platform where students can
  join their university community, communicate with other students,
  share updates, posters, images, and voice messages.
</p>

---

# 📋 Table of Contents

* [📱 About UniHive](#-about-unihive)
* [🎥 App Demo](#-app-demo)
* [🎯 Core Objectives](#-core-objectives)
* [✨ Key Features](#-key-features)
* [📱 Application Screenshots](#-application-screenshots)
* [🤖 AI-Powered Content Moderation](#-ai-powered-content-moderation)
* [🏗️ Technology Stack](#️-technology-stack)
* [🏛️ Application Architecture](#️-application-architecture)
* [📂 Project Structure](#-project-structure)
* [🔄 Data Flow](#-data-flow)
* [🗄️ Firestore Data Structure](#️-firestore-data-structure)
* [☁️ Media Storage Architecture](#️-media-storage-architecture)
* [📱 Application Flow](#-application-flow)
* [🎨 UI/UX Design](#-uiux-design)
* [🔐 Security](#-security)
* [⚙️ Installation & Setup](#️-installation--setup)
* [🔒 GitHub Security](#-github-security)
* [📸 Screenshots](#-screenshots)
* [🚀 Current Progress](#-current-progress)
* [🔮 Future Enhancements](#-future-enhancements)
* [👨‍💻 Developer](#-developer)
* [📄 License](#-license)

---

# 📱 About UniHive

**UniHive** is a modern, mobile-first university community chat
application designed specifically for university students.

The core purpose of UniHive is to provide dedicated digital communities
for universities where students can communicate, share university-related
updates, discuss events, and interact with other members of their university.

Unlike traditional social media platforms such as Instagram or Facebook,
UniHive focuses on **university-based communities and student communication**
rather than influencer-style profiles or public social media feeds.

Students can:

* Create an account and securely log in
* Search for and select their university
* Join their university community
* Communicate through community chat
* Send text messages
* Share images and posters
* Send voice messages
* Manage their profiles
* Participate in university-related discussions

UniHive also includes a server-side AI moderation architecture designed
to help maintain a safer and more respectful community environment.

---

# 🎥 App Demo

<table align="center">
<tr>

<td align="center">
<b>Onboarding Demo</b><br><br>
<img src="https://github.com/user-attachments/assets/ca137935-fe8d-4263-82b8-31de31e50b95" width="280" alt="Onboarding Demo">
</td>

<td align="center">
<b>Admin Dashboard Demo</b><br><br>
<img src="https://github.com/user-attachments/assets/501a3cd6-a740-4cb9-96a8-97af562490ff" width="280" alt="Admin Dashboard Demo">
</td>

<td align="center">
<b>User Login & Chat Demo</b><br><br>
<img src="https://github.com/user-attachments/assets/3ea332aa-d019-4c79-8e02-dfe40e088611" width="280" alt="User Login & Chat Demo">
</td>

</tr>
</table>

---

# 🎯 Core Objectives

The main objectives of UniHive are:

* Create dedicated digital communities for universities
* Allow students to easily discover and join their university community
* Provide a focused communication platform for university students
* Enable students to share university-related content
* Support text, image, poster, and voice communication
* Provide a modern and engaging mobile experience
* Use AI-powered moderation to help maintain community safety
* Provide administrators with tools to manage university communities
* Build a scalable and maintainable application architecture
* Separate UI, business logic, data access, and external services
* Provide an architecture suitable for future production deployment

---

# ✨ Key Features

## 🔐 Authentication

UniHive uses **Firebase Authentication** for user authentication.

Features include:

* User registration
* Email and password login
* Secure authentication
* Firebase UID-based user identity
* User profile management
* Logout functionality

---

## 🏫 University Communities

UniHive is organized around university-based communities.

Students can:

* Search for universities
* Browse available university communities
* View university information
* View community information
* Select their university
* Join their university community
* Access their university community chat

The application uses an automatic membership approach.

When a student selects and enters a university community, the student
becomes a member of that community and can participate in its communication.

There is no separate social-media-style "follow" system for joining a
university community.

---

## 💬 Community Chat

UniHive provides a modern community chat experience inspired by
popular messaging applications.

The chat experience includes:

* Text messages
* Sent and received message bubbles
* Message timestamps
* Sender information
* Typing indicators
* Online status indicators
* Emoji support
* Attachment options
* Image and poster sharing
* Voice messages

The main purpose of the chat system is to provide a focused communication
space for members of a university community.

---

## 🖼️ Image & Poster Sharing

Students can share:

* University posters
* Event posters
* Announcements
* Images
* Community updates

Media files are stored using **Cloudinary**, while **Cloud Firestore**
stores the associated message metadata and media URL.

### Data Flow

```text
Flutter
   ↓
Cloudinary
   ↓
Get Media URL
   ↓
Firestore
```

Cloudinary stores the actual media file.

Firestore stores the media URL and associated message information.

This approach prevents large media files from being stored directly
inside Firestore.

---

## 🎙️ Voice Messages

UniHive supports voice message communication.

Users can:

* Record voice messages
* See voice recording states
* Send voice notes
* Play received voice messages
* View voice message duration

### Data Flow

```text
Flutter
   ↓
Record Audio
   ↓
Cloudinary
   ↓
Get Audio URL
   ↓
Firestore
```

Cloudinary stores the actual audio file, while Firestore stores the
audio URL and message metadata.

---

## 👤 User Profile

UniHive provides a dedicated user profile section.

Users can:

* View their profile picture
* Change their profile picture
* Edit their full name
* View their university
* Change their password
* Log out

The normal student profile is separate from the Admin Dashboard.

---

## 🛠️ Admin Dashboard

UniHive includes an administrator interface for managing university
communities.

The Admin Dashboard provides functionality for:

* Viewing community statistics
* Managing university communities
* Adding new university communities
* Deleting university communities
* Viewing community information
* Monitoring community activity

The Admin Dashboard is intended for platform and community management
and is separate from the normal student experience.

---

# 📱 Application Screenshots

### 🚀 Onboarding

<table align="center">
<tr>

<td align="center">
<b>Onboarding – Screen 2</b><br><br>
<img src="https://github.com/user-attachments/assets/0e0d042c-1c54-44bb-81a2-4eb054ad3703" width="300" alt="Onboarding Screen 2">
</td>

<td align="center">
<b>Onboarding – Screen 3</b><br><br>
<img src="https://github.com/user-attachments/assets/07c783a5-57de-42fc-844c-185eb208eb89" width="300" alt="Onboarding Screen 3">
</td>

<td align="center">
<b>Onboarding – Screen 4</b><br><br>
<img src="https://github.com/user-attachments/assets/7ec3ec33-114c-4d05-8e94-186645ae9e9a" width="300" alt="Onboarding Screen 4">
</td>

</tr>
</table>

---

### 🔐 Authentication

<table align="center">
<tr>

<td align="center">
<b>Admin Login</b><br><br>
<img src="https://github.com/user-attachments/assets/c810434d-01d1-409e-a870-c20718aac014" width="300" alt="Admin Login">
</td>

<td align="center">
<b>User Login</b><br><br>
<img src="https://github.com/user-attachments/assets/eec406cb-15da-4883-bedd-a799d998d28f" width="300" alt="Login Screen">
</td>

<td align="center">
<b>User Sign Up</b><br><br>
<img src="https://github.com/user-attachments/assets/909b35ed-92e5-4387-adb1-23eafb1a3303" width="300" alt="Sign Up">
</td>

</tr>
</table>

---

### 🛠️ Admin Dashboard

<table align="center">
<tr>

<td align="center">
<b>Admin Dashboard</b><br><br>
<img src="https://github.com/user-attachments/assets/22be6a52-acb7-4da6-adf5-dedd25a2c4b9" width="300" alt="Admin Dashboard">
</td>

<td align="center">
<b>University Management</b><br><br>
<img src="https://github.com/user-attachments/assets/2f6fca12-8970-47b1-835b-eacec927abbb" width="300" alt="University Management">
</td>

<td align="center">
<b>Delete University</b><br><br>
<img src="https://github.com/user-attachments/assets/961618ad-d31a-4d91-a694-ac585f4174eb" width="300" alt="Delete University">
</td>

</tr>
</table>

---

### 🎓 Student Dashboard

<table align="center">
<tr>

<td align="center">
<b>First Message</b><br><br>
<img src="https://github.com/user-attachments/assets/2d2abd2e-c2ac-4fab-bd5c-1582f2e59545" width="300" alt="First Message">
</td>

<td align="center">
<b>Student Dashboard</b><br><br>
<img src="https://github.com/user-attachments/assets/629b4a1d-88f2-46e7-a4ee-856132a5634c" width="300" alt="Student Dashboard">
</td>

<td align="center">
<b>No Messages</b><br><br>
<img src="https://github.com/user-attachments/assets/81b06bc7-8e20-4f93-bff2-fe0482f1b6ce" width="300" alt="No Messages">
</td>

</tr>
</table>

---

### 📎 Media Sharing

<table align="center">
<tr>

<td align="center">
<b>Add Picture</b><br><br>
<img src="https://github.com/user-attachments/assets/0ee5c06b-b6bb-464f-83ce-2ff6a95da48b" width="300" alt="Add Picture">
</td>

<td align="center">
<b>Review Picture</b><br><br>
<img src="https://github.com/user-attachments/assets/15919bb9-b9f7-44f2-a0f5-33c5d3ef972b" width="300" alt="Review Picture">
</td>

<td align="center">
<b>Sending Audio</b><br><br>
<img src="https://github.com/user-attachments/assets/cf1b8a0b-b18d-40f5-8c6c-5f9fd54364f1" width="300" alt="Sending Audio">
</td>

</tr>
</table>

---

### 🛡️ AI Message Moderation

<table align="center">
<tr>

<td align="center">
<b>Message After Blocking</b><br><br>
<img src="https://github.com/user-attachments/assets/b2183206-a125-4cc7-b97e-3a4a3a850f54" width="300" alt="Message After Blocking">
</td>

<td align="center">
<b>Unethical Message Detection</b><br><br>
<img src="https://github.com/user-attachments/assets/52a7f408-2e64-468b-ae46-ca888a1321bf" width="300" alt="Unethical Message">
</td>

<td align="center">
<b>Blocked Message</b><br><br>
<img src="https://github.com/user-attachments/assets/b5d9e5f8-cdd1-4486-a237-bcce9610d437" width="300" alt="Blocked Message">
</td>

</tr>
</table>

---

### 👤 Profile & Settings

<table align="center">
<tr>

<td align="center">
<b>Logout</b><br><br>
<img src="https://github.com/user-attachments/assets/6127da19-6787-4ddf-a479-14a81cc11953" width="300" alt="Logout">
</td>

<td align="center">
<b>Profile Settings</b><br><br>
<img src="https://github.com/user-attachments/assets/ce749722-8398-409a-a3d6-97b4fa2cd11a" width="300" alt="Profile Settings">
</td>

<td align="center">
<b>Change Password</b><br><br>
<img src="https://github.com/user-attachments/assets/e384d31a-49a8-41fb-ab25-6c42f5593da9" width="300" alt="Change Password">
</td>

</tr>
</table>

---

# 🤖 AI-Powered Content Moderation

UniHive includes a server-side AI moderation architecture designed
to help maintain a safe and respectful university community.

The moderation system is designed to analyze text messages before
they are stored in Firestore.

The planned backend architecture uses:

* Node.js
* Express.js
* Firebase Admin SDK
* Google Gemini API
* Firebase Authentication
* Cloud Firestore

### Text Message Moderation Flow

```text
User Types Message
        ↓
Flutter App
        ↓
Node.js Backend
        ↓
Verify Firebase ID Token
        ↓
Verify Authenticated User
        ↓
Verify Community Membership
        ↓
Gemini AI Moderation
        ↓
Moderation Decision
       / \
      /   \
   SAFE   UNSAFE
    ↓       ↓
Firestore  Reject
    ↓       ↓
Success   Strike System
              ↓
       Moderation Log
```

### Safe Message

```text
Gemini
   ↓
safe = true
   ↓
Save Message to Firestore
   ↓
Return Success
```

### Unsafe Message

```text
Gemini
   ↓
safe = false
   ↓
Do NOT Save Message
   ↓
Increase User Strike Count
   ↓
Save Moderation Log
   ↓
Return Blocked Response
```

The moderation system is designed to detect harmful content such as:

* Harassment
* Bullying
* Threats
* Hate speech
* Severe abusive language
* Violence
* Sexual harassment
* Self-harm encouragement
* Severe personal attacks

The system is also intended to support:

* English
* Roman Urdu
* Mixed English and Roman Urdu
* University-related conversations

Normal conversations should not be blocked simply because they contain
common slang, Roman Urdu, or casual student discussions.

> **Note:** AI moderation is designed as a server-side backend feature.
> The Gemini API key must never be stored inside the Flutter application.

---

# 🏗️ Technology Stack

## Frontend

| Technology      | Purpose                                       |
| --------------- | --------------------------------------------- |
| Flutter         | Cross-platform mobile application development |
| Dart            | Programming language                          |
| Provider        | State management                              |
| MVVM            | Application architecture                      |
| Material Design | UI components and design system               |

## Firebase & Cloud Services

| Technology               | Purpose                                        |
| ------------------------ | ---------------------------------------------- |
| Firebase Authentication  | User authentication                            |
| Cloud Firestore          | Application database and real-time data        |
| Firebase Admin SDK       | Secure server-side Firebase operations         |
| Cloudinary               | Image, poster, audio, and future video storage |
| Firebase Cloud Messaging | Push notifications if enabled                  |

## Backend

| Technology    | Purpose                    |
| ------------- | -------------------------- |
| Node.js       | Backend runtime            |
| Express.js    | Backend API framework      |
| Google Gemini | AI-powered text moderation |

## Local & Development Tools

| Technology        | Purpose                                |
| ----------------- | -------------------------------------- |
| SharedPreferences | Local onboarding state and preferences |
| Git               | Version control                        |
| GitHub            | Source code hosting                    |

---

# 📦 Important Flutter Dependencies

The project uses Flutter packages for authentication, database access,
media handling, audio recording, playback, local storage, networking,
and application utilities.

| Package              | Purpose                                 |
| -------------------- | --------------------------------------- |
| `provider`           | State management                        |
| `firebase_core`      | Firebase initialization                 |
| `firebase_auth`      | User authentication                     |
| `cloud_firestore`    | Firestore database and real-time data   |
| `cloudinary_public`  | Cloudinary media uploads                |
| `image_picker`       | Image selection                         |
| `file_picker`        | File selection                          |
| `record`             | Audio recording                         |
| `audioplayers`       | Audio playback                          |
| `path_provider`      | File system access                      |
| `shared_preferences` | Local storage                           |
| `http`               | HTTP requests and backend communication |
| `intl`               | Date and time formatting                |
| `logger`             | Application logging                     |

---

# 🏛️ Application Architecture

UniHive follows a **Feature-Based MVVM architecture** supported by
Provider and organized into data, domain, and presentation layers.

The architecture is structured around:

```text
Feature-Based Architecture
        +
MVVM
        +
Provider
        +
Repository Pattern
        +
Service Layer
```

The architecture provides:

* **Modularity** — Features are organized into independent modules
* **Separation of Concerns** — UI, business logic, and data access are separated
* **Maintainability** — Individual features can be modified independently
* **Testability** — Business logic is separated from presentation
* **Scalability** — New features can be added without affecting the entire application

The general application flow is:

```text
View / Screen
      ↓
ViewModel
      ↓
Repository
      ↓
Service / Data Source
      ↓
Firebase / Cloudinary / Node.js
```

---

## Example: Authentication Architecture

```text
Login / Signup Screen
        ↓
Auth ViewModel
        ↓
Auth Repository
        ↓
Auth Service
        ↓
Firebase Authentication
```

---

## Example: Text Message Architecture

```text
Chat Screen
     ↓
Chat ViewModel
     ↓
Chat Repository
     ↓
Node.js API
     ↓
Firebase Authentication Verification
     ↓
Gemini AI Moderation
     ↓
Cloud Firestore
```

---

## Example: Image / Poster Architecture

```text
Chat Screen
     ↓
Chat ViewModel
     ↓
Shared Media ViewModel
     ↓
Shared Media Repository
     ↓
Cloudinary Service
     ↓
Cloudinary
     ↓
Cloud Firestore
```

---

## Example: Voice Message Architecture

```text
Chat Screen
     ↓
Chat ViewModel
     ↓
Voice Service
     ↓
Cloudinary
     ↓
Get Audio URL
     ↓
Cloud Firestore
```

---

# 📂 Project Structure

UniHive follows a **Feature-Based MVVM project structure**.

The project separates shared application infrastructure inside
`lib/core/` from individual feature modules inside `lib/features/`.

The Flutter application and backend are organized separately.

```text
UniHieve/
│
├── lib/
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_assets.dart
│   │   │   ├── app_config.dart
│   │   │   └── app_constants.dart
│   │   │
│   │   ├── routing/
│   │   │   ├── app_router.dart
│   │   │   └── route_names.dart
│   │   │
│   │   ├── services/
│   │   │   ├── cloudinary_service.dart
│   │   │   ├── firebase_service.dart
│   │   │   └── voice_service.dart
│   │   │
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   │
│   │   └── utils/
│   │       ├── base_viewmodel.dart
│   │       ├── extensions.dart
│   │       └── validators.dart
│   │
│   ├── features/
│   │   │
│   │   ├── admin/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   └── services/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       ├── screens/
│   │   │       └── widgets/
│   │   │
│   │   ├── chat/
│   │   │   ├── data/
│   │   │   │   ├── repositories/
│   │   │   │   └── services/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   ├── models/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │
│   │   ├── onboarding/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │
│   │   ├── profile/
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   ├── repositories/
│   │   │   │   └── services/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │
│   │   ├── shared_media/
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   └── repositories/
│   │   │   └── domain/
│   │   │       └── viewmodels/
│   │   │
│   │   ├── splash/
│   │   │   ├── domain/
│   │   │   │   └── viewmodels/
│   │   │   └── presentation/
│   │   │       └── screens/
│   │   │
│   │   └── university/
│   │       ├── data/
│   │       │   ├── repositories/
│   │       │   └── services/
│   │       ├── domain/
│   │       │   └── viewmodels/
│   │       ├── models/
│   │       └── presentation/
│   │           └── screens/
│   │
│   ├── firebase_options.dart
│   └── main.dart
│
├── server/
│   └── src/
│       ├── config/
│       ├── controllers/
│       ├── middleware/
│       ├── routes/
│       ├── services/
│       └── app.js
│
├── assets/
│   └── images/
│
├── android/
├── ios/
├── web/
│
├── pubspec.yaml
└── README.md
```

### Directory Structure Breakdown

| Directory                    | Purpose                                               |
| ---------------------------- | ----------------------------------------------------- |
| `lib/core/`                  | Shared application infrastructure                     |
| `lib/core/constants/`        | Asset paths, configuration, and application constants |
| `lib/core/routing/`          | Centralized application navigation and route names    |
| `lib/core/services/`         | Shared Firebase, Cloudinary, and voice services       |
| `lib/core/theme/`            | Centralized application theme                         |
| `lib/core/utils/`            | Base ViewModels, extensions, and validators           |
| `lib/features/`              | Feature-based application modules                     |
| `lib/features/admin/`        | Administrative dashboard functionality                |
| `lib/features/auth/`         | Authentication functionality                          |
| `lib/features/chat/`         | Community chat functionality                          |
| `lib/features/onboarding/`   | First-time user onboarding                            |
| `lib/features/profile/`      | User profile functionality                            |
| `lib/features/shared_media/` | Shared media models, repositories, and ViewModels     |
| `lib/features/splash/`       | Application splash functionality                      |
| `lib/features/university/`   | University selection and related functionality        |
| `server/`                    | Node.js backend                                       |
| `server/src/config/`         | Backend configuration                                 |
| `server/src/controllers/`    | Backend request controllers                           |
| `server/src/middleware/`     | Backend middleware                                    |
| `server/src/routes/`         | Backend API routes                                    |
| `server/src/services/`       | Backend service logic and external integrations       |
| `assets/`                    | Static application assets                             |
| `android/`                   | Android-specific project files                        |
| `ios/`                       | iOS-specific project files                            |
| `web/`                       | Flutter web platform support                          |

---

# 🔄 Data Flow

## Text Messages

Text messages are processed through the Node.js backend so they can
be moderated before being stored in Firestore.

```text
Flutter
   ↓
Node.js Backend
   ↓
Firebase ID Token Verification
   ↓
Authenticated User Verification
   ↓
Community Membership Verification
   ↓
Gemini AI Moderation
   ↓
Moderation Decision
   ↓
Firestore
```

---

## Images / Posters

```text
Flutter
   ↓
Image / File Selection
   ↓
Shared Media Module
   ↓
Cloudinary Service
   ↓
Cloudinary
   ↓
Get Media URL
   ↓
Firestore
```

Cloudinary stores the actual image or poster.

Firestore stores the media URL and message metadata.

---

## Voice Notes

```text
Flutter
   ↓
Voice Service
   ↓
Record Audio
   ↓
Cloudinary
   ↓
Get Audio URL
   ↓
Firestore
```

Cloudinary stores the actual audio file.

Firestore stores the audio URL and message metadata.

---

## Future Videos

Video sharing is planned as a future feature.

The intended architecture is:

```text
Flutter
   ↓
Video Selection
   ↓
Cloudinary
   ↓
Get Video URL
   ↓
Firestore
```

Cloudinary will store the actual video file, while Firestore will
store the video URL and associated metadata.

---

# 🗄️ Firestore Data Structure

UniHive uses Cloud Firestore to store structured application data.

The main collections include:

```text
users/

universities/

communities/

community_messages/

private_chats/

moderation_logs/

user_strikes/

reports/
```

---

## Users

Stores application-specific user information.

Typical information includes:

```text
userId
fullName
email
profileImage
universityId
createdAt
```

Firebase Authentication manages the user's authentication account,
while Firestore stores additional application-specific user data.

---

## Universities

Stores university community information.

Typical fields include:

```text
name
logo
memberCount
messageCount
status
createdAt
```

---

## Community Messages

Stores text and media message metadata.

Typical fields include:

```text
messageId
senderId
communityId
messageType
message
mediaUrl
timestamp
```

---

## Moderation Logs

Stores AI moderation information.

Typical fields include:

```text
userId
messageId
moderationResult
category
confidence
reason
timestamp
```

---

## User Strikes

Stores moderation strike information for users who repeatedly
violate community guidelines.

---

## Reports

Stores user-submitted reports for potentially inappropriate
or problematic content.

---

# ☁️ Media Storage Architecture

UniHive uses **Cloudinary** for storing large media files.

Large media files are not stored directly inside Firestore.

```text
                    Cloudinary
                        │
             ┌──────────┼──────────┐
             │          │          │
             ▼          ▼          ▼
          Images      Audio      Videos
             │          │          │
             └──────────┼──────────┘
                        │
                        ▼
                   Media URL
                        │
                        ▼
                    Firestore
```

Cloudinary stores the actual media files.

Firestore stores:

* Media URL
* Sender ID
* Community ID
* Message type
* Caption
* Timestamp
* Other message metadata

---

# 📱 Application Flow

```text
                    App Launch
                        │
                        ▼
                   Splash Screen
                        │
                        ▼
                First Time User?
                   /        \
                 Yes         No
                 ↓            ↓
            Onboarding      Login
                 │            │
                 └─────┬──────┘
                       ↓
                 Authentication
                       │
                       ▼
              University Selection
                       │
                       ▼
            Join University Community
                       │
                       ▼
                Community Chat
                  /    |    \
                 /     |     \
                ▼      ▼      ▼
             Text    Image   Voice
              │        │       │
              ▼        ▼       ▼
           Node.js  Cloudinary Cloudinary
              │        │       │
              ▼        └───┬───┘
           Gemini           │
              │             │
              └──────┬──────┘
                     ▼
                 Firestore
```

---

# 🎨 UI/UX Design

UniHive follows a modern, premium, and visually engaging mobile
UI/UX design approach.

The design language includes:

* Modern Gen-Z aesthetics
* Dark and vibrant visual themes
* Smooth gradients
* Glassmorphism
* Soft neumorphism
* Rounded UI components
* Interactive cards
* Floating action buttons
* Smooth page transitions
* Micro-interactions
* Animated message bubbles
* Voice recording animations
* Poster preview animations
* Animated onboarding illustrations
* Responsive layouts

The application uses centralized theme configuration to maintain
consistent visual styling across the application.

---

# 🔐 Security

UniHive uses multiple security mechanisms to protect application data
and user accounts.

These include:

* Firebase Authentication
* Firebase ID token verification
* Firebase Admin SDK
* Firestore security rules
* Server-side Gemini API key
* Environment variables for secrets
* Secure backend communication
* Cloudinary media storage

Sensitive credentials must never be committed to the repository.

---

# ⚙️ Installation & Setup

## Prerequisites

Before running UniHive, install:

* Flutter SDK
* Dart SDK
* Android Studio or VS Code
* Node.js and npm
* Firebase account
* Cloudinary account

---

## 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/unihive.git
```

```bash
cd unihive
```

---

## 2. Install Flutter Dependencies

```bash
flutter pub get
```

---

## 3. Configure Firebase

Create or connect your Firebase project and configure the required
Firebase services.

Required services include:

* Firebase Authentication
* Cloud Firestore
* Firebase Cloud Messaging if enabled

Configure the appropriate Firebase configuration files for the
platforms being used.

---

## 4. Configure Cloudinary

Configure Cloudinary for media uploads.

Required configuration includes:

```text
Cloud Name
Upload Preset
```

Cloudinary is used for:

* Images
* Posters
* Voice notes
* Future videos

Private Cloudinary API secrets must not be exposed in the Flutter
application or committed to GitHub.

---

## 5. Configure Node.js Backend

Navigate to the server directory:

```bash
cd server
```

Install dependencies:

```bash
npm install
```

Configure the required backend environment variables.

Example:

```env
GEMINI_API_KEY=your_gemini_api_key
PORT=5000
```

Never commit the `.env` file to GitHub.

---

## 6. Configure Firebase Admin SDK

The Node.js backend uses Firebase Admin SDK for secure
server-side Firebase operations.

The Firebase service account credentials must remain private.

Example backend structure:

```text
server/
└── src/
    ├── config/
    ├── controllers/
    ├── middleware/
    ├── routes/
    ├── services/
    └── app.js
```

If a Firebase service account JSON file is required by the backend,
keep it private and add it to `.gitignore`.

Recommended entries:

```gitignore
.env
serviceAccount.json
```

Never upload Firebase service account private keys to GitHub.

---

## 7. Run the Node.js Backend

From the server directory, start the backend using the project's
configured npm script.

For example:

```bash
npm start
```

Keep the backend running while testing features that depend on
the Node.js API.

---

## 8. Run the Flutter Application

From the Flutter project root:

```bash
flutter run
```

---

# 🔒 GitHub Security

Before pushing the project to GitHub, make sure sensitive files and
credentials are excluded from version control.

Recommended `.gitignore` entries include:

```gitignore
.env
serviceAccount.json
*.jks
*.keystore
```

Never upload:

* Gemini API keys
* Firebase service account private keys
* Cloudinary API secrets
* Production credentials
* Private environment variables

If a secret is accidentally pushed to GitHub, immediately revoke
or rotate the exposed credential.

---

# 📸 Screenshots

Add screenshots of the application here.

Recommended screenshots include:

* Splash Screen
* Onboarding
* Login
* Signup
* University Selection
* Community Chat
* Image / Poster Sharing
* Voice Messages
* User Profile
* Admin Dashboard

Example:

```markdown
## 📱 Application Screenshots

| Splash | Onboarding | Login |
|--------|------------|-------|
| ![Splash](screenshots/splash.png) | ![Onboarding](screenshots/onboarding.png) | ![Login](screenshots/login.png) |

| University Selection | Community Chat | Profile |
|----------------------|----------------|---------|
| ![University](screenshots/university.png) | ![Chat](screenshots/chat.png) | ![Profile](screenshots/profile.png) |
```

---

# 🚀 Current Progress

The UniHive project currently includes the following major
application components and architecture:

* [x] Feature-based Flutter architecture
* [x] MVVM architecture
* [x] Provider state management
* [x] Core application infrastructure
* [x] Centralized routing
* [x] Centralized theme system
* [x] Firebase integration
* [x] Firebase Authentication
* [x] Cloud Firestore integration
* [x] Cloudinary media integration
* [x] Splash module
* [x] Onboarding module
* [x] Authentication module
* [x] University selection module
* [x] Community chat module
* [x] Shared media module
* [x] Image and poster sharing
* [x] Voice recording and playback
* [x] User profile module
* [x] Admin dashboard module
* [x] Node.js backend structure
* [ ] AI-powered text moderation integration
* [ ] Push notifications
* [ ] Video sharing

---

# 🔮 Future Enhancements

Planned future improvements include:

* 🎥 Video sharing
* 📞 Voice and video calls
* 🔔 Push notifications
* 🌐 Explore other university communities
* 📊 Advanced moderation analytics
* 🚨 User reporting system
* 📅 University event management
* 🔎 Advanced university search
* 👥 Private student chats
* 🛡️ Advanced AI moderation analytics
* 📱 Google Play Store deployment
* 🚀 Production backend deployment
* 📄 File and document sharing
* 📊 Community polls and surveys

---

# 👨‍💻 Developer

## Maaz

Computer Science Student
Flutter Developer
Mobile Application Developer
AI & Software Development Enthusiast

---

# 📄 License

This project is currently developed for educational, portfolio,
and Final Year Project purposes.

---

# ⭐ UniHive

> **Connect. Communicate. Belong.**

A university community platform designed to bring students together
in one focused digital space.
