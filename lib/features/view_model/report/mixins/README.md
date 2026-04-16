# Günlük Rapor ViewModel Mixins 🧠

Bu dizin, `DailyReportViewModel`'ın iş mantığını parçalara ayırmak ve 250 satır sınırına uymak için kullanılan mixin'leri içerir.

## Mimari Kararlar
- **Modülerlik:** API çağrıları ve veri yönetimi birbirinden ayrılmıştır.
- **Single Responsibility:** Her mixin yalnızca kendi alanındaki (API veya Data) işlemlerden sorumludur.

## İçerik
- `daily_report_api_mixin.dart`: Tüm asenkron API/Servis çağrılarını yönetir.
- `daily_report_data_mixin.dart`: Rapor verileri üzerinde CRUD (Ekleme, Silme, Güncelleme) işlemlerini yönetir.

## Değişiklik Günlüğü (16.04.2026)
- **Yeni:** ViewModel refaktörü kapsamında oluşturuldu.
- **Gerekçe:** 250 satır kuralına uyum ve Clean Code standartları.
