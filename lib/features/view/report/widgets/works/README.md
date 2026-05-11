# Yapılan İşler Tablosu Bileşenleri

Rapor ekranındaki "Yapılan İşler" tablosunda kullanılan bileşenler.

## Yapılan Değişiklikler
- `works_table.dart` içindeki satır yapısı bağımsız bir widget'a taşındı.

## Eklenen Dosyalar
- `work_row_item.dart`: Tablodaki her bir iş kalemini temsil eden, tarih formatlama ve aksiyon menüsü içeren bileşen.

## Mimari Kararlar ve Teknik Gerekçe
- **Atomic Components:** Tablo satırları bağımsız birimler haline getirilerek ana tablo dosyasının okunabilirliği artırıldı.
- **Responsiveness:** Hücre genişlikleri `ReportTableHeader` ile senkronize şekilde dinamik hesaplanacak şekilde kurgulandı.
