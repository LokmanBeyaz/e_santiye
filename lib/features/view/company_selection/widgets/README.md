# Firma Seçim Bileşenleri

Kullanıcının ana firmayı seçtiği ekranda kullanılan yardımcı bileşenler.

## Yapılan Değişiklikler
- `company_selection_view.dart` dosyası modüler parçalara ayrıldı.

## Eklenen/Güncellenen Dosyalar
- `company_grid_list.dart`: Firma listesi grid yapısı.
- `company_selection_action_button.dart`: "Devam Et" butonu ve token alma süreci yönetimi.
- `company_selection_empty_state.dart`: Firma bulunamadığında gösterilen boş ekran.

## Mimari Kararlar ve Teknik Gerekçe
- **Code Reuse:** Proje seçim ekranıyla aynı tasarım dili ve kod yapısı kullanılarak geliştirme hızı ve tutarlılık sağlandı.
- **Error Handling:** Token alma sürecindeki hataların kullanıcıya iletilmesi mantığı butona kapsüllendi.
