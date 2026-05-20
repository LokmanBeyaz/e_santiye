# Model Katmanı - Rapor Modelleri

Bu dizin, günlük raporlama modülünde kullanılan veri modellerini içerir.

## Yapılan Değişiklikler (18.05.2026)
- **`subcontractor_model.dart`:** `SubcontractorModel.fromJson` metodu, API'den gelen verilerdeki kimlik anahtarı uyumsuzluğunu gidermek için `id` alanını yedek (fallback) değer olarak kabul edecek şekilde güncellendi.
- **Mimari Gerekçe:** API tarafında select isteklerinden dönen veride birincil anahtar bazen `id` olarak, bazen de `taseronPersonelCariBaglantiId` olarak dönebilmektedir. Mobil uygulamanın bu veriyi doğru şekilde parse edebilmesi ve silme/güncelleme gibi işlemleri API'ye başarıyla iletebilmesi için veri toleransı (data tolerance) arttırılmış ve anahtar uyumsuzluğundan kaynaklanan "silme işleminin tetiklenmeme" bug'ı kökten çözülmüştür.

## Yapılan Değişiklikler
- `personnel_model.dart` dosyası, 250 satır sınırını aştığı için atomik parçalara ayrıldı.
- Sorumlulukların ayrılması (Separation of Concerns) prensibi uyarınca personel verileri mantıksal alt gruplara bölündü.

## Güncellenen Dosyalar
- `personnel_model.dart`: Ana model dosyası, alt modelleri (Identity, WorkInfo vb.) kompozisyon yapısıyla içerecek şekilde güncellendi.

## Mimari Kararlar ve Teknik Gerekçe
- **Kompozisyon (Composition):** Dev devasa sınıflar yerine küçük, yönetilebilir sınıflar kullanılarak hem okunabilirlik artırıldı hem de birim test (unit test) yazımı kolaylaştırıldı.
- **MVVM Uyumu:** Viewmodel katmanında veriye erişim daha kontrollü hale getirildi.
