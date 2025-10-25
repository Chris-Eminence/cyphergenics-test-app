# Cyphergenics Test App

A Flutter mobile application developed as part of the Cyphergenics technical assessment.

## 📱 About

This project demonstrates modern Flutter development practices and clean architecture principles. The app showcases proficiency in state management, API integration, responsive UI design, and best practices in mobile application development.

## ✨ Features

- **Clean Architecture**: Separation of concerns with well-defined layers
- **State Management**: Efficient state handling for optimal performance with Bloc
- **Responsive Design**: Adaptive UI that works across different screen sizes
- **API Integration**: RESTful API consumption with proper error handling
- **Modern UI/UX**: Intuitive and user-friendly interface
- **Error Handling**: Comprehensive error management and user feedback

## 🚀 Getting Started

### Prerequisites

Before running this application, ensure you have the following installed:

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / Xcode (for mobile development)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Chris-Eminence/cyphergenics-test-app.git
   cd cyphergenics-test-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build for Release

**Android**
```bash
flutter build apk --release
```

**iOS**
```bash
flutter build ios --release
```

## 📂 Project Structure

```
lib/
├── constants/           # Core color constants, 
├── feature/           # Feature layer (screens, widgets, state management), each screen is a feature.
└── main.dart       # Application entry point
```

## 🛠 Tech Stack

- **Framework**: Flutter
- **Language**: Dart
- **State Management**:  Bloc
- **HTTP Client**: http

## 📦 Key Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_fonts: ^6.3.2
  flutter_svg: ^2.2.1
  flutter_bloc: ^9.1.1
  http: ^1.5.0
  flutter_hooks: ^0.21.3+1
```


## 📸 Screenshots

<!-- Add screenshots of your app here -->
<p align="center">
  <img src="screenshots/ss1.png" width="250" alt="Screenshot 1"/>
  <img src="screenshots/ss2.png" width="250" alt="Screenshot 2"/>
 </p>

## 🎯 Key Implementations

- **Asynchronous Operations**: Efficient handling of async operations with Future and Stream
- **Responsive Layout**: Adaptive layouts using MediaQuery and LayoutBuilder
- **Navigation**: Clean navigation implementation with named routes
- **Theme Management**: Consistent theming across the application

## 📝 API Integration

The app integrates with https://freecryptoapi.com/documentation/ to provide:
- Fetch list of crypto currencies
- Uses scroll controller to load 10 items per view
- Displays more information on a particular coin when clicked



## 🤝 Contributing

This is a test project, but feedback and suggestions are welcome!

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is part of a technical assessment for Cyphergenics.

## 👨‍💻 Developer

**Chris Eminence**
- GitHub: https://github.com/Chris-Eminence
- Twitter(X): _chrieminence

## 🙏 Acknowledgments

- Cyphergenics team for the opportunity
- Flutter community for excellent documentation and packages
 
---

⭐ If you found this project interesting, please consider giving it a star!

