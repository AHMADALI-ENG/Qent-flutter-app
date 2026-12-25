# Qent (Quality Rental) — Flutter Car Rental & Marketplace App

**Qent** is a cross-platform mobile application built with **Flutter** and **Dart** for buying, selling, and renting cars. It is designed with a clean, modular architecture using **BLoC/Cubit** for state management and **Dio** for REST API communication.

## Key Features
- **Authentication & Onboarding:** Splash screens, login, signup, and password reset flows.
- **Car Discovery & Search:** Browse vehicles with search functionality and detailed listings.
- **Notifications & Messaging:** In-app notifications and messaging screens for user communication.
- **Reviews & Support:** User reviews, support center, and report submission screens.
- **User Profile:** Manage personal account details and preferences.

## Tech Stack
- **Framework:** Flutter & Dart
- **State Management:** BLoC / Cubit
- **Networking:** Dio
- **UI/UX:** Custom reusable widgets (`bottom_nav_bar_widget`, `custom_app_bar2`, `custom_button_icon`, `custom_material_button`, `custom_text_field`)

## Project Structure
```text
lib/
├── view/       # Application screens (login, signup, search, profile, reviews, etc.)
└── widget/     # Reusable UI components