# MindEase - Mobil Ruh Sağlığı Uygulaması

MindEase, kullanıcıların stres, kaygı ve olumsuz duygularla başa çıkmasına yardımcı olmak için geliştirilmiş AI destekli bir mobil ruh sağlığı uygulamasıdır.

## 🎯 Özellikler

- **Ruh Hali Takibi**: Günlük duygularınızı kaydedin ve takip edin
- **AI Sohbet Botu**: Duygusal destek için yapay zeka destekli sohbet
- **Rehberli Meditasyonlar**: Farklı sürelerde meditasyon seansları
- **Nefes Egzersizleri**: 4-7-8 tekniği ile stres azaltma
- **Şükür Günlüğü**: Minnettarlık hislerinizi yazın
- **İlerleme Takibi**: Ruh hali istatistiklerinizi görüntüleyin
- **Topluluk Desteği**: Anonim olarak deneyimlerinizi paylaşın
- **Mini Oyunlar**: Zihinsel sağlığınızı destekleyen aktiviteler

## 📱 Ekran Görüntüleri

Uygulama aşağıdaki ekranları içerir:
- Giriş / Kayıt Ekranı
- Ana Sayfa (Ruh Hali Takibi)
- AI Sohbet Botu
- Meditasyon Modülü
- Aktiviteler
- İlerleme Raporları
- Topluluk Forumu

## 🛠️ Teknolojiler

- **Flutter**: Cross-platform mobil geliştirme
- **Hive**: Yerel veri depolama (offline mood tracking)
- **Provider**: State management
- **Google Fonts**: Tipografi
- **FL Chart**: Grafik ve istatistikler
- **Firebase** (Opsiyonel): Authentication & Firestore

## 📦 Kurulum

### Gereksinimler

- Flutter SDK (3.0.0 veya üzeri)
- Dart SDK
- Android Studio / Xcode
- Git

### Adımlar

1. **Projeyi Klonlayın**
```bash
git clone <repository-url>
cd mindease_app
```

2. **Bağımlılıkları Yükleyin**
```bash
flutter pub get
```

3. **Uygulamayı Çalıştırın**

Android için:
```bash
flutter run -d android
```

iOS için:
```bash
flutter run -d ios
```

Web için:
```bash
flutter run -d chrome
```

## 🏗️ Proje Yapısı

```
lib/
├── main.dart                 # Ana uygulama giriş noktası
├── models/                   # Veri modelleri
│   └── mood_entry.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   └── mood_provider.dart
└── screens/                  # Uygulama ekranları
    ├── login_screen.dart
    ├── register_screen.dart
    ├── home_screen.dart
    ├── chat_screen.dart
    ├── meditation_screen.dart
    ├── activities_screen.dart
    ├── progress_screen.dart
    └── community_screen.dart
```

## 🎨 Tasarım

Uygulama modern, kullanıcı dostu bir arayüz sunar:
- **Ana Renk**: #6B8CFF (Mavi-Mor)
- **Arka Plan**: #F5F6FA (Açık Gri)
- **Font**: Poppins (Google Fonts)
- **Stil**: Material Design 3

## 🔒 Gizlilik ve Güvenlik

- Kullanıcı verileri yerel olarak cihazda saklanır (Hive)
- Topluluk paylaşımları anonim olarak yapılır
- GDPR uyumlu veri işleme (gelecek güncellemeler)

## 🚀 Gelecek Geliştirmeler

- [ ] Firebase entegrasyonu (gerçek zamanlı senkronizasyon)
- [ ] Daha fazla dil desteği (İngilizce, Almanca, Fransızca)
- [ ] Gerçek terapistlerle entegrasyon
- [ ] Sesli günlüklendirme
- [ ] Apple Watch / Wearable entegrasyonu
- [ ] Podcast bölümleri
- [ ] Gelişmiş AI özellikleri (OpenAI API entegrasyonu)

## 👥 Ekip

- Yusuf Nokay (2211505026)
- Berkuk Çelik (2211505002)
- Ramazan Ayaz (2211505064)

## 📄 Lisans

Bu proje eğitim amaçlı geliştirilmiştir.

## 🤝 Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Değişikliklerinizi commit edin (`git commit -m 'Add some amazing feature'`)
4. Branch'inizi push edin (`git push origin feature/amazing-feature`)
5. Pull Request açın

## 📞 İletişim

Sorularınız için: mindease@support.com

## 🙏 Teşekkürler

MindEase'i tercih ettiğiniz için teşekkür ederiz. Zihinsel sağlığınız bizim için önemlidir! 💙
