# alab_task

A Flutter application demonstrating a **login**, **dashboard navigation**, and **posts viewing** with offline support.

---

## Features

- **Login**
    - Enter mobile number (10 digits) to simulate OTP login.
    - OTP is simulated as `1234`.
    - Beautiful UI with Lottie animation and blur effect.

- **Dashboard**
    - Welcome screen with grid-based feature cards.
    - Navigation to Posts, Profile, Settings, and About sections.
    - Logout functionality.

- **Posts**
    - Fetch posts from `https://jsonplaceholder.typicode.com/posts`.
    - Offline caching using `SharedPreferences`.
    - Pull-to-refresh and retry on API failure.

---

## Screens

1. **LoginScreen** – Phone number input + OTP authentication.
2. **DashboardScreen** – Grid navigation with cards.
3. **PostsScreen** – List of posts with offline support.

---

## Installation

1. Clone the repository:

```bash
git clone https://github.com/AjaySharuha/Task.git
