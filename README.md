
# Musium

A new Flutter project.

## Setup Project ⚙️
Install Flutter 3.29.3
### Setup FVM

```terminal
brew tap leoafarias/fvm
brew install fvm
fvm install 3.29.3
fvm use 3.29.3
which fvm
```

### Delete FVM

```terminal
fvm remove {version}
brew install fvm
fvm install 3.29.3
fvm use 3.29.3
which fvm
```

### Other cmd

```terminal
fvm list
fvm doctor
brew uninstall fvm
brew untap leoafarias/fvm
```

### Auto Gen

```terminal
fvm flutter pub run build_runner build --delete-conflicting-outputs
```

### Setup All When checkout new branch

```terminal
fvm flutter clean && fvm flutter pub get && fvm flutter pub run build_runner build --delete-conflicting-outputs  && cd ios && pod install && pod update && cd ..
```

or

```terminal
flutter clean && flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs  && cd ios && pod install && pod update && cd ..
```

### Cấu hình Android Studio (Nếu sử dụng)

Preferences ==> Languages & Frameworks ==> Flutter ==> thay đổi đường dẫn tới phiên bản sdk FVM mong muốn
