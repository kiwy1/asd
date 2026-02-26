# Useful Commands - E-Commerce Project

## 🚀 Getting Started

### Install Dependencies
```bash
flutter pub get
```

### Run the App
```bash
# Run on connected device/emulator
flutter run

# Run on specific device
flutter devices
flutter run -d <device-id>

# Run in debug mode (default)
flutter run

# Run in release mode (better performance)
flutter run --release

# Run on web
flutter run -d chrome
```

### Hot Reload & Restart
```bash
# While app is running:
r     # Hot reload (fast, preserves state)
R     # Hot restart (slower, resets state)
q     # Quit
```

## 🔧 Development Commands

### Code Analysis
```bash
# Run linter
flutter analyze

# Format code
flutter format .

# Format specific file
flutter format lib/main.dart
```

### Clean Build
```bash
# Clean build files
flutter clean

# Clean and rebuild
flutter clean && flutter pub get && flutter run
```

### Check for Updates
```bash
# Check Flutter version
flutter --version

# Upgrade Flutter
flutter upgrade

# Check for outdated packages
flutter pub outdated

# Upgrade packages
flutter pub upgrade
```

## 🗄️ Database Commands

### Reset Database
To reset the database and reload sample data:

1. **Option 1: Uninstall and Reinstall**
```bash
# Uninstall from device
flutter clean
flutter run
```

2. **Option 2: Clear App Data**
- Android: Settings → Apps → m92 → Storage → Clear Data
- iOS: Uninstall app from device

### View Database Location
Database is stored at:
- Android: `/data/data/com.example.m92/databases/ecommerce.db`
- iOS: Library/Application Support/ecommerce.db

## 📱 Device Management

### List Devices
```bash
flutter devices
```

### Run on Specific Platform
```bash
# Android
flutter run -d android

# iOS (Mac only)
flutter run -d ios

# Web
flutter run -d chrome

# Windows
flutter run -d windows

# macOS
flutter run -d macos

# Linux
flutter run -d linux
```

## 🏗️ Build Commands

### Android
```bash
# Build APK
flutter build apk

# Build APK (split per ABI for smaller size)
flutter build apk --split-per-abi

# Build App Bundle (for Play Store)
flutter build appbundle

# Install APK on device
flutter install
```

### iOS (Mac only)
```bash
# Build iOS app
flutter build ios

# Build for release
flutter build ios --release
```

### Web
```bash
# Build web app
flutter build web

# Serve locally
flutter run -d web-server --web-port=8080
```

### Desktop
```bash
# Build Windows (Windows only)
flutter build windows

# Build macOS (Mac only)
flutter build macos

# Build Linux (Linux only)
flutter build linux
```

## 🧪 Testing Commands

### Run Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run tests with coverage
flutter test --coverage

# View coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Integration Tests
```bash
# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 📊 Performance

### Performance Profiling
```bash
# Run in profile mode
flutter run --profile

# Open DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

### App Size Analysis
```bash
# Analyze app size
flutter build apk --analyze-size
flutter build appbundle --analyze-size
```

## 🐛 Debugging

### Debug Commands
```bash
# Run with debugging
flutter run --debug

# Attach debugger
flutter attach

# View logs
flutter logs

# Screenshot
flutter screenshot
```

### Flutter Doctor
```bash
# Check Flutter setup
flutter doctor

# Detailed check
flutter doctor -v

# Check specific platform
flutter doctor --android-licenses
```

## 📦 Package Management

### Add Packages
```bash
# Add a package
flutter pub add package_name

# Add dev dependency
flutter pub add --dev package_name

# Example: Add new dependency
flutter pub add http
```

### Remove Packages
```bash
# Remove package
flutter pub remove package_name
```

### Update Packages
```bash
# Get dependencies
flutter pub get

# Upgrade to latest versions
flutter pub upgrade

# Upgrade specific package
flutter pub upgrade package_name
```

## 🎨 Generate Code

### Icons & Splash Screen
```bash
# Generate app icons (requires flutter_launcher_icons)
flutter pub run flutter_launcher_icons

# Generate splash screen (requires flutter_native_splash)
flutter pub run flutter_native_splash:create
```

## 📝 Git Commands (if using version control)

### Initialize Git
```bash
git init
git add .
git commit -m "Initial commit: E-Commerce Product Catalog"
```

### Common Git Commands
```bash
# Check status
git status

# Add changes
git add .

# Commit changes
git commit -m "Your message"

# Push to remote
git push origin main

# Pull from remote
git pull origin main
```

## 🔍 Useful Development Commands

### Open in IDE
```bash
# Open in VS Code
code .

# Open in Android Studio
studio .
```

### Run with Specific Configuration
```bash
# Run with custom entry point
flutter run -t lib/main_dev.dart

# Run with specific flavor
flutter run --flavor development

# Run with dart defines
flutter run --dart-define=BASE_URL=https://api.example.com
```

## 📱 Emulator Management

### Android Emulator
```bash
# List emulators
emulator -list-avds

# Start emulator
emulator -avd <avd_name>

# Start emulator in background
emulator -avd <avd_name> &
```

### iOS Simulator (Mac only)
```bash
# List simulators
xcrun simctl list devices

# Boot simulator
xcrun simctl boot <device_id>

# Open Simulator app
open -a Simulator
```

## 🔄 Common Workflows

### Fresh Start
```bash
flutter clean
flutter pub get
flutter run
```

### Deploy to Device
```bash
flutter build apk --release
flutter install
```

### Check Everything
```bash
flutter doctor -v
flutter analyze
flutter test
```

### Full Build Cycle
```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

## 🎯 Project Specific Commands

### View Sample Data
The app automatically loads sample data on first run. To modify sample data:
```bash
# Edit the file
code lib/database/sample_data.dart

# Run app (will use new data after clean install)
flutter clean
flutter run
```

### Check Database Queries
All SQL queries are in:
```bash
code lib/database/database_helper.dart
```

### Modify UI
```bash
# Main screens
code lib/screens/home_screen.dart
code lib/screens/product_detail_screen.dart
code lib/screens/cart_screen.dart
code lib/screens/favorites_screen.dart
```

## 🆘 Troubleshooting Commands

### Build Issues
```bash
flutter clean
rm -rf pubspec.lock
flutter pub get
flutter run
```

### Gradle Issues (Android)
```bash
cd android
./gradlew clean
cd ..
flutter run
```

### Pod Issues (iOS, Mac only)
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter run
```

### Clear Cache
```bash
flutter pub cache repair
```

## 📖 Documentation

### View Documentation
```bash
# Open Flutter docs
flutter doctor
flutter help

# View specific command help
flutter run --help
flutter build --help

# View package documentation
flutter pub global activate dhttpd
flutter pub global run dhttpd --path=doc/api
```

## 🎓 Learning Commands

### Create New Project (for reference)
```bash
flutter create my_app
cd my_app
flutter run
```

### Sample Apps
```bash
# Create sample app
flutter create --sample=material.Scaffold.1 mysample
```

## 💡 Tips

1. **Quick Reload**: Use `r` for hot reload while debugging
2. **Clean Builds**: Run `flutter clean` if you encounter strange errors
3. **Check Doctor**: Run `flutter doctor` regularly
4. **Analyze Code**: Use `flutter analyze` before committing
5. **Format Code**: Run `flutter format .` to maintain code style

## 🔗 Useful Links

- Flutter Docs: https://docs.flutter.dev
- Dart Docs: https://dart.dev
- Package Repository: https://pub.dev
- Flutter DevTools: https://docs.flutter.dev/tools/devtools

---

**Quick Reference Card**

```
Common Commands:
├── flutter run              # Start app
├── flutter clean            # Clean build
├── flutter pub get          # Get packages
├── flutter analyze          # Check code
├── flutter test             # Run tests
├── flutter build apk        # Build Android
└── flutter doctor           # Check setup

While Running:
├── r                        # Hot reload
├── R                        # Hot restart
└── q                        # Quit

Troubleshooting:
└── flutter clean && flutter pub get && flutter run
```
