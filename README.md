# 🌊 Sea Trip — Flutter Travel Application

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)
![Dart](https://img.shields.io/badge/Dart-3.x-blue)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20Architecture-success)
![Cubit](https://img.shields.io/badge/State%20Management-Cubit-blue)
![Firebase](https://img.shields.io/badge/Backend-Firebase-orange)

A modern Flutter travel application built using **Clean Architecture**, **Cubit (BLoC)**, and **Firebase**.

The project currently focuses on building a scalable authentication system with **Firebase Authentication**, including Email & Password authentication and Google Sign-In.

The application follows clean code principles, separation of concerns, dependency injection, and a structured architecture that allows the project to scale easily as new travel features are added.

---

## 📱 Current Features

* 🔐 User Login
* 📝 User Registration
* 📧 Email & Password Authentication
* 🔑 Google Sign-In
* 🔥 Firebase Authentication
* ⚡ Loading & Error Handling
* 🧠 Cubit State Management
* 🏗 Clean Architecture
* 💉 Dependency Injection
* 📱 Responsive UI
* 🎨 Clean & Modern UI

---

## 🚧 Upcoming Features

The application is currently under development. Upcoming features include:

* 🏖 Explore Sea Destinations
* 🔍 Search Trips
* 📅 Trip Booking
* 🧳 My Bookings
* ❤️ Favorite Trips
* 👤 User Profile
* 🌍 Explore Different Destinations

---

## 📸 Screenshots

### Onboarding


<img width="300"  alt="Screenshot_20260903_225231_com_example_sea_trip_app_MainActivity" src="https://github.com/user-attachments/assets/ccb6c3a7-6085-46c4-9e9c-04f909c3b72e" />

<img width="300"  alt="Screenshot_20260903_225237_com_example_sea_trip_app_MainActivity" src="https://github.com/user-attachments/assets/12247807-a007-4594-a8c1-7c1fcb577a0e" />

<img width="300"  alt="Screenshot_20260903_225242_com_example_sea_trip_app_MainActivity" src="https://github.com/user-attachments/assets/f7751e1f-a1bf-4553-8ebc-005185e9d225" />




### Authentication


<img width="300"  alt="Screenshot_20260903_225252_com_example_sea_trip_app_MainActivity" src="https://github.com/user-attachments/assets/bab4c023-d9b2-443d-ba0a-e1a15577be72" />

<img width="300"  alt="Screenshot_20260903_225258_com_example_sea_trip_app_MainActivity" src="https://github.com/user-attachments/assets/4f5c065c-aa1b-41f1-afa0-9a88d292df8a" />



---

## 🏗️ Project Structure

```text
lib/
│
├── core/
│   ├── di/
│   ├── exceptions/
│   ├── utils/
│   └── widgets/
│
├── data/
│   ├── data_sources/
│   ├── models/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── use_cases/
│
├── features/
│   ├── auth/
│   │   ├── login/
│   │   ├── register/
│   │   ├── forgot_password/
│   │   └── google_login/
│   │
│   └── Ui/
│       └── Pages/
│
├── firebase_options.dart
│
└── main.dart
```

---

## 🧠 Architecture

The application follows **Clean Architecture** principles.

```text
Presentation Layer
        │
        ▼
Cubit (State Management)
        │
        ▼
Domain Layer
│
├── Entities
├── Repository Contracts
└── Use Cases
        │
        ▼
Data Layer
│
├── Repository Implementations
├── Remote Data Sources
└── Models
        │
        ▼
Firebase
│
├── Firebase Authentication
└── Google Sign-In
```

---

## 🏛️ Authentication Flow

The authentication system is built using Clean Architecture.

```text
UI
 │
 ▼
Cubit
 │
 ▼
Use Case
 │
 ▼
Repository Contract
 │
 ▼
Repository Implementation
 │
 ▼
Remote Data Source
 │
 ▼
Firebase Authentication
```

This structure helps separate business logic from the UI and makes the application easier to maintain, test, and scale.

---

## 🛠️ Tech Stack

* Flutter
* Dart
* Firebase Authentication
* Google Sign-In
* Cubit (flutter_bloc)
* Clean Architecture
* GetIt
* Injectable
* Firebase Core
* Flutter ScreenUtil

---

## 📦 Main Packages

| Package            | Purpose                 |
| ------------------ | ----------------------- |
| flutter_bloc       | State Management        |
| firebase_core      | Firebase Initialization |
| firebase_auth      | User Authentication     |
| google_sign_in     | Google Authentication   |
| get_it             | Dependency Injection    |
| injectable         | Dependency Injection    |
| flutter_screenutil | Responsive UI           |

---

## 🔐 Authentication Features

### Email & Password

Users can:

* Create a new account.
* Login using Email and Password.
* Authenticate securely using Firebase Authentication.
* Handle loading and error states.

### Google Sign-In

Users can authenticate using their Google account through:

* Google Sign-In.
* Firebase Authentication.
* Secure credential authentication.

---

## 🚀 Getting Started

### Clone Repository

```bash
git clone https://github.com/engkareemmohamed12-max/sea_trip_app.git
```

### Install Dependencies

```bash
flutter pub get
```

### Firebase Setup

Connect the project with your Firebase project and add the required Firebase configuration files.

### Run the Application

```bash
flutter run
```

---

## 💼 Skills Demonstrated

* Clean Architecture
* Cubit State Management
* Firebase Authentication
* Google Sign-In
* Repository Pattern
* Use Case Pattern
* Dependency Injection
* GetIt & Injectable
* Error Handling
* Authentication Flow
* Responsive UI Development
* Clean Code Principles
* SOLID Principles
* Scalable Flutter Development

---

## 🚧 Project Status

**Currently Under Development** 🚀

The authentication system is implemented, and more travel and booking features will be added in future updates.

---

## 👨‍💻 Developer

**Karim Mohamed**

Flutter Developer

### Connect with Me

* LinkedIn: https://www.linkedin.com/in/kareem-mohamed-flutter/
* GitHub: https://github.com/engkareemmohamed12-max
