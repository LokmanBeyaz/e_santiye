# Project Selection ViewModel 🧠

Proje seçim ekranının iş mantığını (Business Logic) yöneten katmandır.

## Yapılan Değişiklikler (10.04.2026)
- **`isSelectionValid` Getter eklendi**: UI katmanındaki butonun durumunu (enabled/disabled) daha merkezi yönetmek için eklendi.
- **Validation Logic**: Proje seçimi durumunu takip eden mantık güçlendirildi.

## Teknik Kararlar
- MVVM prensiplerine uygun olarak UI'ın doğrudan veri kontrolü yapması yerine ViewModel üzerinden durum okuması sağlanmıştır.
