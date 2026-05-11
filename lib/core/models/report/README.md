# Model Katmanı - Rapor Modelleri

Bu dizin, günlük raporlama modülünde kullanılan veri modellerini içerir.

## Yapılan Değişiklikler
- `personnel_model.dart` dosyası, 250 satır sınırını aştığı için atomik parçalara ayrıldı.
- Sorumlulukların ayrılması (Separation of Concerns) prensibi uyarınca personel verileri mantıksal alt gruplara bölündü.

## Güncellenen Dosyalar
- `personnel_model.dart`: Ana model dosyası, alt modelleri (Identity, WorkInfo vb.) kompozisyon yapısıyla içerecek şekilde güncellendi.

## Mimari Kararlar ve Teknik Gerekçe
- **Kompozisyon (Composition):** Dev devasa sınıflar yerine küçük, yönetilebilir sınıflar kullanılarak hem okunabilirlik artırıldı hem de birim test (unit test) yazımı kolaylaştırıldı.
- **MVVM Uyumu:** Viewmodel katmanında veriye erişim daha kontrollü hale getirildi.
