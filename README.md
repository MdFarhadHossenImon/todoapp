<div align="center">

<img src="assets/images/logo22.svg" alt="Task Manager logo" width="120" />

# ✅ Task Manager App

**A full-featured Flutter to-do app with user accounts, task status tracking, password recovery and profile management, all connected to a REST API.**

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.5-0175C2?logo=dart&logoColor=white)
![REST API](https://img.shields.io/badge/Backend-REST%20API-4CAF50)
![Auth](https://img.shields.io/badge/Auth-Token%20based-FF9800)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-3DDC84?logo=android&logoColor=white)

### 🚀 [Open the live demo](https://mdfarhadhossenimon.netlify.app/task-manager/)

The demo uses sample data. Sign in with any email and a password of 7 or more characters.

</div>

---

## 📌 About

The **Task Manager** app helps you organize your work by moving tasks through four stages: **New → Progress → Completed / Cancelled**. It was built while learning Flutter at **Ostad** and covers a real production flow: sign up, sign in, CRUD on tasks, status counts, password reset with OTP, and profile editing with photo upload.

## ✨ Features

### 🔐 Account
- **Sign up** with email, first and last name, mobile and password
- **Sign in** with token-based authentication
- Token and user data saved with `shared_preferences` (auto login)
- **Forgot password**: email → 6-digit **PIN verification** → **set a new password**
- **Update profile**: edit details and upload a **profile photo** (`image_picker` + Base64)
- Logout from the app bar

### 📝 Tasks
- **Add new task** with title and description
- **Status summary cards** showing counts for New, Progress, Completed and Cancelled
- Separate tabs for each status in the **bottom navigation bar**
- **Change status** of any task from a dialog
- **Delete** tasks
- **Pull to refresh** task lists

## 📱 Screens

| Auth | Tasks | Profile |
|---|---|---|
| Splash | New tasks (+ summary) | Update profile |
| Sign in | Progress tasks | Photo picker |
| Sign up | Completed tasks | |
| Forgot password (email) | Cancelled tasks | |
| PIN verification | Add new task | |
| Reset password | | |

## 🌐 API Endpoints

| Feature | Endpoint |
|---|---|
| Register / Login | `/registration`, `/login` |
| Create task | `/createTask` |
| List by status | `/listTaskByStatus/{New \| Progress \| Completed \| Cancelled}` |
| Status counts | `/taskStatusCount` |
| Update status | `/updateTaskStatus/{id}/{status}` |
| Delete task | `/deleteTask/{id}` |
| Update profile | `/profileUpdate` |
| Recover password | `/RecoverVerifyEmail/{email}`, `/RecoverVerifyOtp/{email}/{otp}`, `/RecoverResetPassword` |

All URLs live in `lib/data/utils/urls.dart`.

> ⚠️ This course server was offline when last checked in December 2026, so run the app in demo mode (see below).

## 🛠️ Tech Stack

| Purpose | Package |
|---|---|
| Networking | [`http`](https://pub.dev/packages/http) + custom `NetworkCaller` |
| Local storage | [`shared_preferences`](https://pub.dev/packages/shared_preferences) |
| OTP input | [`pin_code_fields`](https://pub.dev/packages/pin_code_fields) |
| Profile photo | [`image_picker`](https://pub.dev/packages/image_picker) |
| SVG images | [`flutter_svg`](https://pub.dev/packages/flutter_svg) |

## 📂 Project Structure

```text
lib/
├── main.dart
├── app.dart                        # MaterialApp + theme
├── data/
│   ├── models/                     # User, Task, TaskStatusCount, NetworkResponse…
│   ├── services/network_caller.dart# GET / POST wrapper with token header
│   └── utils/urls.dart             # API endpoints
└── ui/
    ├── controllers/auth_controller.dart   # Saves token + user
    ├── screens/                    # Splash, auth, tasks, profile
    ├── utils/                      # Colors, asset paths
    └── widgets/                    # TaskCard, TaskSummaryCard, TMAppBar…
```

## 🚀 Getting Started

```bash
# Clone
git clone https://github.com/MdFarhadHossenImon/todoapp.git
cd todoapp

# Install packages
flutter pub get

# Run
flutter run

# Run with sample data, without the server
flutter run --dart-define=DEMO_MODE=true
```

**Requirements:** Flutter SDK with Dart `^3.5.3`.

> ℹ️ The backend uses plain `http://`. On Android 9+ you may need `android:usesCleartextTraffic="true"` in `AndroidManifest.xml`.

## 🗺️ Roadmap

- [ ] Edit task title and description
- [ ] Due dates and reminders
- [ ] Search and filter tasks
- [ ] Dark mode

## 👨‍💻 Author

**Md Farhad Hossen Imon**: [GitHub](https://github.com/MdFarhadHossenImon) · [LinkedIn](https://www.linkedin.com/in/md-farhad-hossen-imon-403a25259/)

<div align="center">

⭐ If you like this project, give it a star!

</div>
