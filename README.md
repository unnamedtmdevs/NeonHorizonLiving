# Neon Horizon Living

A uniquely crafted lifestyle app designed to enhance daily living, facilitate hobbies, and support personal development.

## Overview

Neon Horizon Living provides practical solutions, motivation, and insights for self-improvement through four core features:

- **Daily Planner** - Customizable schedule creation, reminders, and task management
- **Hobby Tracker** - Log and track progress for your hobbies and interests
- **Personal Goals** - Document goals with actionable insights and progress tracking
- **Inspiration Feed** - Curated motivational content to fuel continuous growth

## Design & Theme

- **Futuristic tech-forward aesthetic** with a clean, modern UI
- **Color Scheme:**
  - Background: `#081567` (Deep Blue)
  - Accent: `#FCD826` (Bright Yellow)
- Follows Apple Human Interface Guidelines
- Responsive design optimized for iPhone and iPad

## Technical Specifications

### Requirements
- **iOS 15.6+** - No iOS 16/17 exclusive features
- SwiftUI-based interface
- MVVM architecture
- **No permissions required** - No notifications, location, or cloud access
- Local storage only (UserDefaults)

### Architecture

```
NeonHorizonLiving/
├── App/
│   ├── NeonHorizonLivingApp.swift
│   └── ContentView.swift
├── Core/
│   ├── Theme.swift
│   ├── Extensions.swift
│   └── AppStorageKeys.swift
├── Components/
│   ├── NeonButton.swift
│   ├── NeonCard.swift
│   ├── NeonTextField.swift
│   └── ProgressBar.swift
├── Features/
│   ├── Views/
│   │   ├── OnboardingView.swift
│   │   ├── DailyPlannerView.swift
│   │   ├── HobbyTrackerView.swift
│   │   ├── PersonalGoalsView.swift
│   │   ├── InspirationFeedView.swift
│   │   └── SettingsView.swift
│   └── ViewModels/
│       ├── OnboardingViewModel.swift
│       ├── DailyPlannerViewModel.swift
│       ├── HobbyTrackerViewModel.swift
│       ├── PersonalGoalsViewModel.swift
│       └── SettingsViewModel.swift
├── Models/
│   ├── Task.swift
│   ├── Hobby.swift
│   ├── Goal.swift
│   └── InspirationPost.swift
└── Services/
    ├── DataSyncService.swift
    └── NotificationService.swift
```

## Features

### 1. Daily Planner
- Create and manage daily tasks
- Set task priorities (Low, Medium, High)
- Schedule reminders for tasks
- Track completion progress
- Visual progress indicators

### 2. Hobby Tracker
- Add and categorize hobbies
- Log practice sessions with duration
- Track total hours and session count
- View hobby statistics
- Custom icons for each hobby

### 3. Personal Goals
- Create goals with categories (Health, Career, Financial, etc.)
- Set target dates
- Define and track milestones
- Monitor progress percentage
- Mark goals as complete

### 4. Inspiration Feed
- Daily curated motivational content
- Filter by category (Motivation, Mindfulness, Productivity, etc.)
- Expandable post cards
- Real, meaningful content

### 5. Settings
- User profile management
- Local data refresh
- Account deletion (reset app state)
- **No permissions requested**

## Onboarding Experience

- Engaging 5-step onboarding flow
- Personalization with user name and goal selection
- @AppStorage for data persistence
- Smooth animations and transitions

## Data Persistence

- **Local Storage Only**: @AppStorage and UserDefaults
- **No Cloud Sync**: All data stored locally on device
- **No Permissions Required**: Privacy-first approach
- **Data Reset**: Complete account deletion option in settings

## Privacy & Permissions

- **Zero Permissions**: No notifications, location, or cloud access requested
- **100% Local**: All data stored on device using UserDefaults
- **No Network**: No internet connection required
- **Privacy First**: Your data never leaves your device

## Build Instructions

### Prerequisites
- Xcode 14.0+
- iOS 15.6+ SDK
- Swift 5.7+

### Building the Project

```bash
# Clone or open the project
cd NeonHorizonLiving

# Build for simulator
xcodebuild build -scheme "NeonHorizonLiving" \
  -destination 'platform=iOS Simulator,name=iPhone 15 Pro Max,OS=18.3.1'

# Build for device
xcodebuild build -scheme "NeonHorizonLiving" \
  -destination 'platform=iOS,name=Your Device Name'
```

### Running the App

1. Open `NeonHorizonLiving.xcodeproj` in Xcode
2. Select your target device or simulator
3. Press `Cmd + R` to build and run

## App Store Compliance

- **Zero Permissions Required** - No privacy concerns
- Privacy-focused data handling - 100% local storage
- Real, meaningful content (no placeholders)
- Fully functional features
- Proper error handling
- Clean, professional UI/UX
- No network access required

## Testing Checklist

### Build & Runtime
- ✅ App compiles successfully
- ✅ No crashes on launch
- ✅ No runtime errors

### UI Verification
- ✅ Tested on iPhone SE (small screen)
- ✅ Tested on iPhone 15 Pro Max (large screen)
- ✅ Tested on iPad Air 11-inch (M3)
- ✅ No clipped text or overlapping elements
- ✅ Proper scroll functionality

### Features
- ✅ Onboarding flow works correctly
- ✅ Daily planner task management
- ✅ Hobby tracking and session logging
- ✅ Personal goals with milestones
- ✅ Inspiration feed with filtering
- ✅ Settings and account deletion

### Data & Logic
- ✅ @AppStorage persistence works
- ✅ Data sync service functional
- ✅ Notifications properly scheduled
- ✅ Reset functionality clears all data

## Version History

### Version 1.0.0
- Initial release
- Daily Planner feature
- Hobby Tracker feature
- Personal Goals feature
- Inspiration Feed feature
- Full onboarding experience
- Settings with data management

## License

Copyright © 2026 Neon Horizon Living. All rights reserved.

## Support

For questions or support, please contact the development team.

---

**Built with SwiftUI | Designed for iOS 15.6+ | 100% Privacy-Focused | Zero Permissions**
