# BucketList

An iOS app to mark and save important places on an interactive map with biometric authentication.

## Screenshots
<img width="300" alt="image" src="https://github.com/user-attachments/assets/06b01704-ac59-41ae-9de4-45277b5090ab" />
<img width="300" alt="BucketList Edit View" src="https://github.com/user-attachments/assets/9f8c6911-112d-4316-a7bb-36a05144e018" />
<img width="300" alt="image" src="https://github.com/user-attachments/assets/1273431c-4ae2-4910-8c07-7021c7520275" />

## Features

- 📍 Mark places on an interactive map by tapping
- 🔐 Secure authentication with Face ID / Touch ID
- 📝 Add custom names and descriptions to your places
- 🌍 Automatic Wikipedia information about nearby locations
- 💾 Secure local data persistence with file protection
- 🗺️ Switch between Standard and Hybrid map views
- 🗑️ Delete places with confirmation dialog
- ✏️ Edit existing locations with nearby place suggestions
- 🎯 Context menu for quick edit/delete actions
- ✨ Haptic feedback for user interactions

## Tech Stack

- **SwiftUI** - Modern declarative UI framework
- **MapKit** - Interactive map and location services
- **Core Location** - Geographic coordinate handling
- **Local Authentication** - Face ID / Touch ID biometric security
- **Codable** - JSON encoding/decoding for data persistence
- **async/await** - Modern Swift concurrency for API calls
- **MVVM Architecture** - Clean separation of concerns with ViewModels
- **@Observable** - Modern state management (iOS 17+)

## Requirements

- iOS 17.4+
- Xcode 15.3+
- Device with Face ID or Touch ID (for biometric authentication)

## Installation

1. Clone the repository
```bash
git clone https://github.com/matibelloni/BucketList.git
```

2. Open the project in Xcode
```bash
cd BucketList
open BucketList.xcodeproj
```

3. Build and run on simulator or physical device
   - Select your target device
   - Press `Cmd + R` or click the Run button

## Project Structure

```
BucketList/
├── BucketListApp.swift           # App entry point
├── ContentView.swift              # Main map view
├── ContentView-ViewModel.swift    # Main view logic and state
├── EditView.swift                 # Location edit interface
├── EditView-ViewModel.swift       # Edit view logic
├── Location.swift                 # Location data model
├── Result.swift                   # Wikipedia API response models
└── Assets.xcassets/               # App assets and icons
```

## How It Works

1. **Authentication**: On launch, the app requests biometric authentication
2. **Add Locations**: Tap anywhere on the map to create a new location marker
3. **Edit Details**: Long-press a marker to edit name and description
4. **Nearby Info**: View Wikipedia articles about nearby places automatically
5. **Delete**: Use the context menu to remove unwanted locations
6. **Map Styles**: Switch between standard and satellite views using the map button

## Key Learning Points

This project demonstrates:
- Integration of MapKit with modern SwiftUI
- Biometric authentication implementation
- Secure file-based data persistence
- RESTful API consumption with async/await
- MVVM architecture pattern
- SwiftUI's @Observable macro for state management
- Haptic feedback for enhanced UX
- Context menus and confirmation dialogs

## API Integration

The app fetches nearby place information from the Wikipedia API:
- Radius: 10km around selected location
- Returns up to 50 nearby articles
- Includes titles, descriptions, and coordinates
- Handles loading and error states gracefully
