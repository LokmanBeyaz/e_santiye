# Project Selection View 🏗️

Bu dizin, kullanıcının işlem yapmak istediği projeyi seçtiği ekranı barındırır.

## Yapılan Değişiklikler (10.04.2026)
- **Projeye Git Butonu Revizyonu**: Ana firma seçim sayfasındaki "Devam Et" butonu ile hem görsel hem de mantıksal olarak uyumlu hale getirildi.
- **AnimatedSwitcher Entegrasyonu**: Buton üzerine yüklenme simgesi ve metin geçişleri için animasyon eklendi.
- **Validation Logic**: Butonun aktif/pasif olma durumu `isSelectionValid` durumuna bağlandı.

## Teknik Kararlar
- Proje bütününde buton standartlarını korumak adına `ElevatedButton.styleFrom` kullanımı `ThemeData` ile daha uyumlu hale getirildi.
