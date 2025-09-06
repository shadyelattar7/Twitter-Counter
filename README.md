# 🐦 Twitter Counter

A sample iOS project built with **SwiftUI**, **MVVM**, and **modular architecture** to replicate Twitter’s character counting logic (280 characters limit).

## ✨ Features
- ✅ Real-time tweet character counting
- ✅ Handles **links, emojis, and CJK characters** according to Twitter’s official rules
- ✅ Character limit enforcement (max 280)
- ✅ Copy & clear text actions
- ✅ Mock posting tweets (with success/failure simulation)
- ✅ Unit tests with coverage for Domain layer

## 🛠 Tech Stack
- **Swift 5.9 / iOS 17**
- **SwiftUI** for UI
- **MVVM** for presentation layer
- **Swift Package Manager (SPM)** for modularization
- **XCTest** for unit testing

## 📂 Project Structure
```
TwitterCounter/
 ├── Domain/          # Business logic (UseCases, Entities, Repositories)
 ├── Data/            # Data layer (API integration, mock repos)
 ├── Presentation/    # SwiftUI views & ViewModels
 ├── TweetAPI/        # API endpoints & configs
 ├── CoreNetwork/     # Reusable network client
 └── Tests/           # Unit tests for all modules
```

## 🚀 Getting Started

1. Clone the repo:
   ```bash
   git clone https://github.com/YourUsername/Twitter-Counter.git
   cd Twitter-Counter
   ```

2. Open `TwitterCounter.xcworkspace` in Xcode.

3. Build & run on iOS Simulator (iOS 17+).

## 🧪 Running Tests
Run unit tests with:
```bash
⌘ + U
```
or via **Product > Test** in Xcode.

## 📸 Screenshots
<p align="center">
  <img src="https://github.com/user-attachments/assets/217fb9b1-d991-4ceb-b713-05472dbc1c44" width="300" alt="Tweet Counter Screenshot"/>
</p>

## 🔮 Future Improvements
- Integration with Twitter API for real posting
- CI/CD integration with GitHub Actions
- More advanced UI/UX (animations, dark mode)
