# Modern Daily - Günlük Uygulaması

Modern Daily, günlük düşüncelerinizi, anılarınızı ve notlarınızı kaydetmenizi sağlayan şık ve kullanıcı dostu bir mobil uygulamadır. Flutter framework'ü ile geliştirilmiş olup, Android, iOS, web ve masaüstü platformlarında çalışır.

## ✨ Özellikler

- **Günlük Girişi Ekleme**: Kolay ve hızlı şekilde yeni günlük girişleri oluşturun
- **Tarih Bazlı Listeleme**: Girişlerinizi tarihe göre sıralı olarak görüntüleyin
- **Detaylı Görüntüleme**: Her girişin detaylarını ayrı bir sayfada inceleyin
- **Modern Tasarım**: Koyu tema ve mor renk paleti ile şık bir arayüz
- **Yerel Veritabanı**: Isar kullanarak verilerinizi cihazınızda güvenli şekilde saklayın
- **Çoklu Platform Desteği**: Android, iOS, Web, Windows, macOS ve Linux'ta çalışır

## 🚀 Kurulum ve Çalıştırma

### Gereksinimler

- Flutter SDK (3.11.4 veya üzeri)
- Dart SDK
- Android Studio (Android geliştirme için) veya Xcode (iOS geliştirme için)

### Adımlar

1. **Projeyi klonlayın veya indirin:**
   ```bash
   git clone <repository-url>
   cd daily
   ```

2. **Bağımlılıkları yükleyin:**
   ```bash
   flutter pub get
   ```

3. **Kod üretimini çalıştırın (Isar için):**
   ```bash
   flutter pub run build_runner build
   ```

4. **Uygulamayı çalıştırın:**
   - Android emülatör veya cihaz için:
     ```bash
     flutter run
     ```
   - Web için:
     ```bash
     flutter run -d chrome
     ```
   - Windows için:
     ```bash
     flutter run -d windows
     ```

## 📱 Kullanım

1. **Uygulama Açılışında**: Hoşgeldin ekranından ana sayfaya geçmek için ekrana dokunun
2. **Ana Sayfa**: Mevcut günlük girişlerinizi liste halinde görün
3. **Yeni Giriş Ekleme**: Sağ alt köşedeki "+" butonuna dokunarak yeni günlük girişi oluşturun
4. **Giriş Detayları**: Listeden herhangi bir girişe dokunarak detaylarını görüntüleyin

## 🏗️ Proje Yapısı

```
lib/
├── main.dart              # Uygulama giriş noktası
├── models/
│   └── daily.dart         # Günlük veri modeli
├── services/
│   └── daily_service.dart # Veritabanı işlemleri
├── ui/
│   ├── home_page.dart     # Ana sayfa
│   ├── add_page.dart      # Yeni giriş ekleme
│   ├── detail_page.dart   # Giriş detayları
│   └── splash_page.dart   # Hoşgeldin sayfası
└── widgets/
    └── daily_card.dart    # Günlük kart bileşeni
```

## 🛠️ Kullanılan Teknolojiler

- **Flutter**: UI framework
- **Dart**: Programlama dili
- **Isar**: NoSQL veritabanı
- **Path Provider**: Dosya yolu yönetimi
- **Intl**: Tarih formatlama

## 📦 Bağımlılıklar

### Ana Bağımlılıklar
- `isar: ^3.1.0` - Veritabanı
- `isar_flutter_libs: ^3.1.0` - Flutter entegrasyonu
- `path_provider: ^2.0.15` - Dosya yolları
- `intl: ^0.19.0` - Uluslararasılaştırma

### Geliştirme Bağımlılıkları
- `build_runner: ^2.4.6` - Kod üretimi
- `isar_generator: ^3.1.0` - Isar kod üretimi

## 🔧 Yapılandırma

Uygulama ayarları `pubspec.yaml` dosyasında bulunur. Tema renkleri ve diğer özelleştirmeler `main.dart` dosyasında tanımlanmıştır.

---

*Modern Daily ile günlüklerinizi modern bir şekilde kaydedin!*
