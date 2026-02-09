# Reach To Go

Reach To Go is a lightweight mobile companion for marketing teams that need instant visibility into live campaign performance while away from the desk.

## Features
- At-a-glance reporting for marketing campaigns and lead activity.
- Quick search and filtering for leads and campaigns.
- Dedicated pages for performance, devices, keywords, and notes.
- Built as a demo mode for showcasing the UX without backend access.

## Target User Scenario
A marketing manager stepping into a client meeting can open Reach To Go to review active campaigns, check lead volume, and confirm performance trends in under a minute—without needing a laptop.

Clients can also review their campaigns, leads, and performance at any time and anywhere.

## Tech Stack & Architecture
- **Flutter** UI (Dart) for cross-platform iOS + Android builds.
- **API integration ready**: app is structured for authenticated REST calls, with demo-mode currently for offline viewing.

## Setup & Run
### Prerequisites
- Flutter SDK (latest stable)
- Xcode (for iOS builds) or Android Studio + Android SDK (for Android builds)

### Platform Notes
- iOS builds require a macOS environment with Xcode installed.
- Android builds require Android SDK tools and an emulator or physical device.

## Demo Instructions
The demo flow is enabled by default (API calls are stubbed). Use the following credentials on the login screen:
- **Email**: `demo`
- **Password**: `demo`

If you plan to connect a real API, replace the stubbed calls in `lib/main_pages/` and `lib/campaign_pages/` with your backend endpoints.

## Testing
```bash
flutter test
```
