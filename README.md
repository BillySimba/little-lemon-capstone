# Little Lemon Food Ordering App (Android App Capstone)

Complete Android application built with **Kotlin**, **Jetpack Compose**, **Navigation Compose**, **SharedPreferences**, **Ktor**, **Room SQLite**, and **Glide**.

## Home Screen Wireframe
![Little Lemon Home Screen Wireframe](wireframe_home_screen.jpg)

## Key Features
- **Onboarding Screen (`Onboarding.kt`):** Captures First Name, Last Name, and Email with validation, persists user registration state in `SharedPreferences`, and routes to `Home`.
- **Home Screen (`Home.kt`):** Header with Little Lemon logo and clickable Profile avatar, Hero section with restaurant description and live search bar, interactive `ORDER FOR DELIVERY!` category filter pills, and a `LazyColumn` food menu list loaded from Room SQLite.
- **Profile Screen (`Profile.kt`):** Displays persisted user details across app restarts, supports back-stack navigation to Home, and includes a `Log out` button that clears `SharedPreferences` and returns to Onboarding.
- **Network & Local Persistence (`MainActivity.kt`, `Network.kt`, `Database.kt`):** Fetches live JSON menu data via Ktor and caches items locally in Room.
