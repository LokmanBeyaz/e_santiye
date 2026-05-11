# Görsel Raporlama Bileşenleri (Image Widgets)

Raporlara görsel ekleme ve düzenleme süreçlerinde kullanılan bileşenler.

## Yapılan Değişiklikler
- `report_image_bottom_sheet.dart` dosyası sorumluluklarına göre parçalandı.

## Eklenen Dosyalar
- `image_category_selector.dart`: Görsel kategorisi (A, B, C) seçimi için dropdown bileşeni.
- `image_selection_area.dart`: Görsel seçme, listeleme ve önizleme alanı.
- `image_action_buttons.dart`: Form aksiyon butonları.

## Mimari Kararlar ve Teknik Gerekçe
- **Single Responsibility:** Her bileşen tek bir işten (seçim, gösterim, aksiyon) sorumlu hale getirildi.
- **Responsive Design:** Görsel önizleme alanı farklı ekran boyutlarına uyumlu hale getirildi.
