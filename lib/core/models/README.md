# Modeller (Data Layer) 📦🧩

Bu dizin, uygulamanın veri yapılarını (PODO - Plain Old Dart Objects) barındırır. Her model, sunucudan gelen veya yerel depolanan veriyi temsil eder.

## Mimari Kararlar
- **Serileştirme:** Tüm modeller `fromJson` ve `toJson` metodlarına sahip olmalıdır.
- **İmmatüabilite (Değişmezlik):** Modeller mümkünse `final` alanlarla tanımlanmalı ve `copyWith` metodları eklenmelidir.
- **Parçalı Yapı:** Karmaşık veri yapıları (örn: Günlük Rapor), alt modellere (Hava Durumu, Personel vb.) bölünerek yönetilir.

## Klasör Yapısı
- **`/report`**: Günlük şantiye raporu ile ilgili tüm alt modeller.
- **`user_model.dart`**: Kullanıcı profili verileri.

## Geliştirme Kuralları
1. Model sınıfları sadece veri tutmalı, iş mantığı barındırmamalıdır.
2. Veri dönüşümleri (Örn: String tarihi DateTime nesnesine çevirme) model içindeki factory metodlarında yapılmalıdır.
