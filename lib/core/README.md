# Core Katmanı (Merkezi Bileşenler) 🛠️💎

Bu dizin, uygulama genelinde paylaşılan, iş mantığından (Business Logic) bağımsız ve projenin "motor" kısmını oluşturan çekirdek bileşenleri içerir.

## Mimari Kararlar
- **Bağımsızlık:** `core` altındaki kodlar, `features` katmanına bağımlı olmamalıdır.
- **Paylaşılabilirlik:** Tüm özellikler (features) bu dizindeki modelleri, servisleri ve yardımcıları ortak kullanır.
- **SOLID Prensipleri:** Özellikle "Dependency Inversion" prensibiyle servis katmanları soyutlanmıştır.

## Klasör Yapısı
- **`/constants`**: Uygulamanın değişmez değerleri (API yolları, metinler, asset yolları).
- **`/extensions`**: Dart diline eklenen ve geliştirme hızını artıran yardımcı metotlar (Responsive scaling, Context helpers).
- **`/models`**: Veri yapıları. Genellikle JSON serileştirme desteğiyle oluşturulur.
- **`/services`**: Veri kaynağı ile iletişim (API, Firebase, Local DB).
- **`/theme`**: Uygulamanın görsel kimliği (Renkler, Fontlar, BorderRadius).

## Sorumluluk Sınırları
Buradaki dosyalar yalnızca uygulama genelini ilgilendiren konfigürasyon ve veri yapılarını tutar. Ekranlara özel mantıklar burada yer alamaz.
