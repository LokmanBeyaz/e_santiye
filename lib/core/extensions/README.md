# Core Extensions 🧩

Bu dizin, uygulama genelinde kullanılan Flutter extension'larını içerir.

## İçerik
- `responsive_helper.dart`: BuildContext üzerinden ekran boyutları, dinamik fontlar ve kısıtlandırılmış (clamp) radius değerlerine erişim sağlar.

## Değişiklik Günlüğü (16.04.2026)
- **Güncelleme:** Radius değerlerine `clamp` sınırlaması getirildi. Ekran büyüdüğünde oluşan orantısız yuvarlaklık sorunu çözüldü.
- **Yeni:** `dynamicFontSize` ve `dynamicPadding/Margin` yetenekleri eklendi.
