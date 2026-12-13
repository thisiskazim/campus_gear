# CampusGear

CampusGear,Software Persona (TNC GROUP) yazılım kursu kapsamında geliştirilen mobil projedir. öğrencilerin teknik proje ve atölye çalışmaları öncesinde ihtiyaç duydukları ekipmanları keşfetmelerini ve hazırlık süreçlerini takip etmelerini sağlayan bir mobil uygulamadır.

## Özellikler

- Ekipman kataloğu ve anlık arama
- Ekipman açıklamaları ve teknik özellikleri
- Hazırlık listesine ekipman ekleme ve çıkarma
- Hazır ve eksik ekipman takibi
- Yüzdelik hazırlık durumu ve ilerleme çubuğu
- Çevrimdışı kullanım

## Kullanılan Teknolojiler

- Flutter 3.50.3
- Dart 3.14.3
- Material Design
- Visual Studio Code
- Android Studio Emulator

Projede herhangi bir harici Flutter paketi kullanılmamıştır. Veriler yerel JSON simülasyonu üzerinden sağlanmaktadır.

## Proje Yapısı

```text
lib/
├── data/
├── models/
├── screens/
├── widgets/
└── main.dart
```

## Kurulum ve Çalıştırma

Flutter SDK'nın ve Android geliştirme ortamının kurulu olması gerekmektedir.

Projeyi bilgisayarınıza klonladıktan sonra proje dizininde aşağıdaki komutları çalıştırın:

```bash
flutter pub get
flutter run
```

Flutter sürümünü kontrol etmek için:

```bash
flutter --version
```

## Ekran Görüntüleri

<p align="center">
  <img src="./screenshots/image2.png" width="220" />
  <img src="./screenshots/image1.png" width="220" />
  <img src="./screenshots/image4.png" width="220" />
  <img src="./screenshots/image3.png" width="220" />
</p>

