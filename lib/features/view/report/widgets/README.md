# Günlük Rapor Widget Bileşenleri 🏗️💎

Bu dizin, `DailyReportView` ekranında kullanılan tüm atomik (Atoms, Molecules, Organisms) bileşenleri içerir.

## Mimari Kararlar
- **SRP (Single Responsibility Principle):** Her dosya yalnızca bir ana bileşenden ve ona ait küçük yardımcı sınıflardan sorumludur. 
- **Dosya Boyutu Kontrolü:** Hiçbir dosya 250 satır sınırını aşamaz.
- **Merkezi Tema:** Tüm görsel değerler `ThemeData`, `context.colors` ve `AppConstants` üzerinden çekilir.
- **MVVM İzolasyonu:** Widget'lar iş mantığı taşımaz, yalnızca `ViewModel` tarafından sağlanan verileri ve callback'leri kullanır.

## Dosya Yapısı
- `report_shared_widgets.dart`: Tablo başlıkları, boş durum mesajları ve ortak diyaloglar.
- `weather_section.dart`: Manuel hava durumu girişi ve listeleme.
- `api_weather_table.dart`: (10.04.2026) Merkezi sistemden gelen hava durumu verilerini izleme tablosu.
- `report_section_card.dart`: Diğer widget'ları sarmalayan, dairesel (+) butonlu ana kart yapısı.
- `personnel_table.dart`: Personel listesi tablosu.
- `subcontractor_table.dart`: Taşeron listesi tablosu.
- `equipment_table.dart`: Ekipman listesi tablosu.
- `works_table.dart`: Yapılan işler tablosu.

## Responsive Standartları
Tüm bileşenler `ResponsiveHelper` ve `MediaQuery` kullanılarak farklı ekran boyutlarına (Mobil, Tablet, Web) uyumlu hale getirilmiştir.
