# Personel Yönetim Bileşenleri

Raporlama sürecinde personel ekleme, seçme ve transfer işlemlerinde kullanılan bileşenler.

## Yapılan Değişiklikler
- `personnel_transfer_dialog.dart` modüler parçalara ayrıldı.
- `personnel_add_panel.dart` yeni parçalı model yapısına uygun hale getirildi.

## Eklenen/Güncellenen Dosyalar
- `personnel_transfer_header.dart`: Diyalog başlığı.
- `personnel_transfer_date_picker.dart`: Tarih seçici alanı.
- `personnel_transfer_actions.dart`: Onay/İptal butonları.

## Mimari Kararlar ve Teknik Gerekçe
- **Dialog Decomposition:** Karmaşık diyalog yapıları parçalanarak 250 satır kuralına uyum sağlandı.
- **Model Synchronization:** Personel ekleme formunda yeni `PersonnelModel` hiyerarşisi (Identity, WorkInfo vb.) entegre edildi.
