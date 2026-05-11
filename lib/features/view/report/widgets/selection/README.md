# Jenerik Seçim Bileşenleri (Selection Widgets)

Uygulama genelinde kullanılan jenerik (generic) veri seçim ekranlarının temel yapı taşları.

## Yapılan Değişiklikler
- `data_selection_bottom_sheet.dart` içindeki jenerik liste ve buton mantığı dışarı çıkarıldı.

## Eklenen Dosyalar
- `selection_list_view.dart`: Jenerik <T> tipinde verileri listeleyen ve seçimi yöneten bileşen.
- `selection_action_buttons.dart`: Seçim onay ve iptal butonları.

## Mimari Kararlar ve Teknik Gerekçe
- **Generic Programming:** Kod tekrarını önlemek için bileşenler jenerik tip desteğiyle kurgulandı.
- **Modülerlik:** Liste görünümü ve buton yapısı ayrıştırılarak farklı seçim ekranlarında (personel, ekipman vb.) kullanılabilir hale getirildi.
