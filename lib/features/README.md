# Features Katmanı (Özellik Modülleri) 🚀✨

Bu dizin, uygulamanın kullanıcıya sunduğu farklı ekranları ve bu ekranların iş mantığını (Business Logic) barındırır. Her özellik, **MVVM** mimarisine uygun olarak kendi içinde organize edilir.

## Mimari Kararlar
- **MVVM Modeli:** Her görünüm (View) bir iş mantığı sağlayıcısına (ViewModel) bağlıdır.
- **İzolasyon:** Özellikler mümkün olduğunca birbirinden bağımsız olmalıdır.
- **Atomic Design:** Arayüz bileşenleri atomik seviyelerde parçalanarak `/widgets` dizinlerinde tutulur.

## Klasör Yapısı
- **`/view`**: Saf UI kodları. Mantıksal karar vermez, sadece ViewModel'den gelen durumu gösterir.
- **`/view_model`**: UI'ın ihtiyaç duyduğu veriyi hazırlayan ve tetiklenen aksiyonları yöneten katman.
- **`/widget`**: Proje genelinde kullanılan veya birden fazla görünümde paylaşılan widget'lar.

## Geliştirme Kuralları
1. Bir View dosyası asla **250 satırı** geçmemelidir. Karmaşık UI'lar alt parçalara ayrılmalıdır.
2. ViewModel içindeki metodlar `safeEmit` veya benzeri güvenli state değişim protokollerine uymalıdır.
3. Hiçbir View doğrudan bir Servis sınıfını çağıramaz.
