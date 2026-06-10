# Go Lanka — Setup & Run Guide

## Prerequisites

- Flutter SDK (stable channel) ≥ 3.0.0
- Xcode ≥ 14 (for iOS Simulator)
- CocoaPods ≥ 1.12.0
- macOS 12+

---

## Step 1: Verify Flutter environment

```bash
flutter doctor -v
```
Fix any issues reported before continuing.

---

## Step 2: Get dependencies

```bash
cd go_lanka
flutter pub get
```

---

## Step 3: iOS Simulator setup

### 3a. Run pod install

```bash
cd ios
pod install --repo-update
cd ..
```

**If you hit arch/M1 issues:**
```bash
cd ios
arch -x86_64 pod install --repo-update
cd ..
```

**If CocoaPods isn't installed:**
```bash
sudo gem install cocoapods
pod setup
```

### 3b. Run on iOS Simulator

```bash
# List available simulators
flutter emulators

# Boot a simulator (e.g. iPhone 15)
open -a Simulator

# Run
flutter run
```

Or target a specific device:
```bash
flutter devices
flutter run -d "iPhone 15"
```

---

## Step 4: macOS desktop

```bash
# Enable macOS desktop if not already
flutter config --enable-macos-desktop

# Install macOS pods
cd macos
pod install --repo-update
cd ..

# Run
flutter run -d macos
```

---

## Step 5: Clean build (if errors persist)

```bash
flutter clean
flutter pub get
cd ios && pod install --repo-update && cd ..
flutter run
```

---

## Common fixes

### "DT_TOOLCHAIN_DIR cannot be used to evaluate" Xcode 15 error
Add to `ios/Podfile` post_install block:
```ruby
config.build_settings['DT_TOOLCHAIN_DIR'] = ''
```

### Minimum deployment target error
Already set to iOS 13.0 in Podfile. Ensure the Runner target in Xcode also uses iOS 13+.

### `pod install` SSL error
```bash
export GEM_HOME="$HOME/.gem"
export PATH="$GEM_HOME/bin:$PATH"
sudo gem install cocoapods -n /usr/local/bin
```

---

## Project structure

```
lib/
  main.dart                         # App entry
  theme/
    app_theme.dart                  # Colors, typography, theme
  models/
    models.dart                     # Data models + sample data
  widgets/
    shared_widgets.dart             # Reusable UI components
  screens/
    language_selection_screen.dart  # Language picker (onboarding)
    home_screen.dart                # Main home with journey planner
    route_options_screen.dart       # Bus/train route listing
    schedule_screen.dart            # Departures + delay view
    live_map_screen.dart            # Live tracking map
```

## User flow

Language Selection → Home (search routes) → Route Options (BUS/TRAIN tabs) → Schedule (On Time or Delayed) → Live Map (Track My Ride)
