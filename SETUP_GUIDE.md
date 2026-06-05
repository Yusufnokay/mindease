# MindEase - Kurulum ve Kullanım Kılavuzu

## 📋 İçindekiler
1. [Sistem Gereksinimleri](#sistem-gereksinimleri)
2. [Flutter Kurulumu](#flutter-kurulumu)
3. [Proje Kurulumu](#proje-kurulumu)
4. [Çalıştırma](#çalıştırma)
5. [Kullanım Kılavuzu](#kullanım-kılavuzu)
6. [Sorun Giderme](#sorun-giderme)

## Sistem Gereksinimleri

### Windows
- Windows 10 veya üzeri (64-bit)
- Disk alanı: en az 2.5 GB
- RAM: en az 4 GB (önerilen 8 GB)

### macOS
- macOS 10.14 (Mojave) veya üzeri
- Xcode 12.0 veya üzeri (iOS geliştirme için)
- Disk alanı: en az 2.5 GB

### Linux
- 64-bit Ubuntu 18.04 veya üzeri
- Disk alanı: en az 1 GB

## Flutter Kurulumu

### 1. Flutter SDK İndirme

**Windows:**
```bash
# Flutter SDK'yi indirin
https://docs.flutter.dev/get-started/install/windows

# ZIP dosyasını C:\src\flutter dizinine çıkarın
# Ortam değişkenlerine flutter\bin yolunu ekleyin
```

**macOS/Linux:**
```bash
# Flutter'ı indirin
git clone https://github.com/flutter/flutter.git -b stable

# PATH'e ekleyin (.bashrc veya .zshrc)
export PATH="$PATH:`pwd`/flutter/bin"

# Değişiklikleri uygulayın
source ~/.bashrc  # veya source ~/.zshrc
```

### 2. Flutter Doktor Kontrolü

```bash
flutter doctor
```

Bu komut eksik bağımlılıkları gösterecektir. Hepsini yükleyin.

### 3. Android Studio Kurulumu (Android için)

1. Android Studio'yu indirin: https://developer.android.com/studio
2. Android SDK'yı yükleyin
3. Android Virtual Device (AVD) oluşturun

### 4. Xcode Kurulumu (iOS için - sadece macOS)

```bash
# Xcode'u App Store'dan indirin
# Komut satırı araçlarını yükleyin
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch

# CocoaPods yükleyin
sudo gem install cocoapods
```

## Proje Kurulumu

### 1. Projeyi Bilgisayarınıza İndirin

Proje dosyalarını bilgisayarınıza kopyalayın veya:

```bash
# Git ile (eğer repository varsa)
git clone <repository-url>
cd mindease_app
```

### 2. Bağımlılıkları Yükleyin

```bash
# Proje dizininde
flutter pub get
```

Bu komut tüm gerekli paketleri yükleyecektir.

### 3. Kod Üretimi (İsteğe Bağlı)

Eğer Hive kod üretimi gerekiyorsa:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Çalıştırma

### Android Emülatör

1. **Android Studio'yu açın**
2. **AVD Manager'ı açın** (Tools > AVD Manager)
3. **Bir emülatör oluşturun** (Create Virtual Device)
4. **Emülatörü başlatın**

Terminalden:
```bash
# Cihazları listeleyin
flutter devices

# Uygulamayı çalıştırın
flutter run
```

### iOS Simulator (sadece macOS)

```bash
# Simulator'ü açın
open -a Simulator

# Uygulamayı çalıştırın
flutter run
```

### Fiziksel Cihaz

**Android:**
1. Cihazda Geliştirici Seçenekleri'ni açın
2. USB Debugging'i etkinleştirin
3. USB ile bağlayın
4. `flutter run` komutunu çalıştırın

**iOS:**
1. Xcode'da proje açın
2. Geliştirici hesabınızla giriş yapın
3. Cihazı seçin ve çalıştırın

### Web (Chrome)

```bash
flutter run -d chrome
```

## Kullanım Kılavuzu

### İlk Çalıştırma

1. **Uygulamayı başlatın**
2. **Kayıt Ol** butonuna tıklayın
3. Adınızı, e-posta ve şifrenizi girin
4. **Kayıt Ol** butonuna tıklayın

### Ana Özellikler

#### 1. Ruh Hali Takibi
- Ana ekranda emoji'lere tıklayarak ruh halinizi seçin
- Seçiminiz otomatik olarak kaydedilir
- İlerlemeler bölümünden geçmişinizi görüntüleyin

#### 2. AI Sohbet Botu
- Alt menüden "Chat" sekmesine gidin
- Mesajınızı yazın ve gönderin
- AI asistan size destek olacaktır

#### 3. Meditasyon
- "Meditation" sekmesinden bir meditasyon seçin
- Play butonuna basın
- Ekrandaki talimatları takip edin

#### 4. Aktiviteler
- "Activities" sekmesine gidin
- Şükür Günlüğü, Nefes Egzersizi veya Mini Oyunları deneyin

#### 5. İlerleme Takibi
- "Progress" sekmesinde:
  - Ruh hali istatistiklerinizi görün
  - Grafiklerinizi inceleyin
  - Son kayıtlarınızı görüntüleyin

#### 6. Topluluk
- "Community" sekmesinde:
  - Diğer kullanıcıların paylaşımlarını okuyun
  - Kendi deneyimlerinizi paylaşın (anonim)
  - Gönderi beğenin ve yorum yapın

## Sorun Giderme

### "Flutter doctor" Hataları

**Android license hatası:**
```bash
flutter doctor --android-licenses
```

**Xcode not properly installed:**
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
```

### Bağımlılık Hataları

```bash
# Cache'i temizleyin
flutter clean

# Paketleri yeniden yükleyin
flutter pub get
```

### Gradle Build Hataları (Android)

```bash
# android/ dizinine gidin
cd android

# Gradle wrapper'ı güncelleyin
./gradlew clean

# Tekrar deneyin
cd ..
flutter run
```

### iOS Build Hataları

```bash
# ios/ dizinine gidin
cd ios

# Pods'ları yeniden yükleyin
rm -rf Pods
rm Podfile.lock
pod install

# Tekrar deneyin
cd ..
flutter run
```

### Hot Reload Çalışmıyor

- `r` tuşuna basın: Hot reload
- `R` tuşuna basın: Hot restart
- `q` tuşuna basın: Uygulamayı durdur

### Performans Sorunları

1. **Release mode'da çalıştırın:**
```bash
flutter run --release
```

2. **Profile mode:**
```bash
flutter run --profile
```

## Geliştirme İpuçları

### VS Code Eklentileri

Önerilen eklentiler:
- Flutter
- Dart
- Flutter Widget Snippets
- Awesome Flutter Snippets

### Debug Modu

```bash
# Debug modunda çalıştır
flutter run --debug

# Verbose output
flutter run -v
```

### Log İzleme

```bash
# Cihaz loglarını izleyin
flutter logs
```

### Build Oluşturma

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web
```

## Ek Kaynaklar

- [Flutter Resmi Dokümantasyon](https://docs.flutter.dev)
- [Dart Dil Rehberi](https://dart.dev/guides)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Flutter Widget Kataloğu](https://docs.flutter.dev/development/ui/widgets)

## Destek

Sorunlarınız için:
- GitHub Issues açın
- mindease@support.com adresine e-posta gönderin
- Topluluk forumumuza katılın

## Başarılar! 🎉

MindEase uygulamanız hazır! Zihinsel sağlığınız için güzel bir yolculuğa çıkın! 💙
