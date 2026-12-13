import '../models/equipment_item.dart';

class EquipmentData {
  static const List<Map<String, Object?>> _itemsJson = [
    {
      'id': 1,
      'name': 'Dijital Multimetre',
      'category': 'Elektronik',
      'imagePath': 'assets/images/multimeter.jpg',
      'description':
          'Elektrik ve elektronik devrelerinde gerilim, akım ve '
          'direnç ölçümü yapmak için kullanılan ölçüm cihazıdır.',
      'specifications': {
        'Ekran': 'Dijital LCD',
        'Gerilim': '600 V',
        'Akım': '10 A',
        'Güç kaynağı': 'Pil',
      },
    },
    {
      'id': 2,
      'name': 'Arduino Uno',
      'category': 'Elektronik',
      'imagePath': 'assets/images/arduino.jpg',
      'description':
          'Öğrencilerin elektronik, robotik ve gömülü sistem '
          'projelerinde kullanabileceği geliştirme kartıdır.',
      'specifications': {
        'Mikrodenetleyici': 'ATmega328P',
        'Çalışma gerilimi': '5 V',
        'Dijital pin': '14',
        'Analog giriş': '6',
      },
    },
    {
      'id': 3,
      'name': '3D Yazıcı',
      'category': 'Prototipleme',
      'imagePath': 'assets/images/3d_printer.jpg',
      'description':
          'Üç boyutlu tasarımların fiziksel prototiplere '
          'dönüştürülmesini sağlayan üretim ekipmanıdır.',
      'specifications': {
        'Baskı teknolojisi': 'FDM',
        'Filament': 'PLA',
        'Baskı alanı': '220 x 220 x 250 mm',
        'Nozul çapı': '0.4 mm',
      },
    },
    {
      'id': 4,
      'name': 'Dijital Kumpas',
      'category': 'Ölçüm',
      'imagePath': 'assets/images/caliper.jpg',
      'description':
          'Parçaların iç çap, dış çap ve derinlik ölçümlerinde '
          'kullanılan hassas ölçüm aletidir.',
      'specifications': {
        'Ölçüm aralığı': '0-150 mm',
        'Çözünürlük': '0.01 mm',
        'Malzeme': 'Paslanmaz çelik',
        'Ekran': 'Dijital LCD',
      },
    },
    {
      'id': 5,
      'name': 'Lehim İstasyonu',
      'category': 'Atölye',
      'imagePath': 'assets/images/soldering_station.jpg',
      'description':
          'Elektronik bileşenlerin devre kartlarına monte '
          'edilmesi ve lehimlenmesi için kullanılan ekipmandır.',
      'specifications': {
        'Güç': '60 W',
        'Sıcaklık aralığı': '200-450 °C',
        'Sıcaklık kontrolü': 'Ayarlanabilir',
        'Uç tipi': 'Değiştirilebilir',
      },
    },
    {
      'id': 6,
      'name': 'Dijital Osiloskop',
      'category': 'Ölçüm',
      'imagePath': 'assets/images/oscilloscope.jpg',
      'description':
          'Elektronik sinyallerin zamana bağlı değişimini '
          'görüntülemek ve analiz etmek için kullanılır.',
      'specifications': {
        'Bant genişliği': '100 MHz',
        'Kanal sayısı': '2',
        'Örnekleme hızı': '1 GSa/s',
        'Ekran': 'Renkli LCD',
      },
    },
    {
      'id': 7,
      'name': 'Koruyucu Gözlük',
      'category': 'İş Güvenliği',
      'imagePath': 'assets/images/safety_goggles.jpg',
      'description':
          'Atölye çalışmaları sırasında gözü sıçrayan '
          'parçalardan korumaya yardımcı olan güvenlik ekipmanıdır.',
      'specifications': {
        'Malzeme': 'Polikarbonat',
        'Lens': 'Şeffaf',
        'Kullanım alanı': 'Atölye',
        'Boyut': 'Standart',
      },
    },
    {
      'id': 8,
      'name': 'Hassas Tornavida Seti',
      'category': 'Atölye',
      'imagePath': 'assets/images/hassas_tornavida.jpg',
      'description':
          'Elektronik cihazların montaj, bakım ve sökme '
          'işlemlerinde kullanılan el aletleri setidir.',
      'specifications': {
        'Parça sayısı': '24',
        'Uç tipi': 'Değiştirilebilir',
        'Malzeme': 'Çelik',
        'Sap': 'Ergonomik',
      },
    },
  ];

  static List<EquipmentItem> getItems() {
    return List<EquipmentItem>.unmodifiable(
      _itemsJson.map(EquipmentItem.fromJson),
    );
  }
}
