# İş Makinesi (Ekipman) Raporlama Bileşenleri 🏗️

Bu dizin, günlük rapordaki "İş Makineleri / Ekipman" tablosunun atomik bileşenlerini barındırır.

## Yapılan Değişiklikler (18.05.2026)
- **MasterToast Entegrasyonu:** İş makinesi silme işlemi (SoftDelete) başarıyla sonuçlandığında veya bir hata oluştuğunda kullanıcının bilgilendirilmesi için projenin genel standartlarına uygun olarak `MasterToast` diyalog bildirimi entegre edildi.
- **Asenkron Güvenlik Kontrolü:** Asenkron veri işlemlerinin ardından `BuildContext` geçerliliği `context.mounted` ile doğrulanarak olası hafıza sızıntıları ve "use_build_context_synchronously" analiz hataları önlendi.

## Yapılan Değişiklikler (17.05.2026)
- **Modularization & SRP:** `EquipmentTable` dosyasının 250 satır sınırını aşmaması ve daha modüler olması için satır işleme ve silme onay diyaloğu mantığı [equipment_row_item.dart](file:///home/lokman/Masa%C3%BCst%C3%BC/e_santiye/lib/features/view/report/widgets/machine/equipment_row_item.dart) dosyasına taşındı.
- **Row Height Standardization:** `EquipmentRowItem` içerisindeki satır dikey dolgusu `context.lowValue * 1.0` olarak güncellendi. Böylece, tüm detay tablolarındaki satırlar aynı görsel yüksekliğe kavuşturuldu.

## Dizin İçeriği
- `machine_operation_dialog.dart`: Yeni iş makinesi çalışması ekleme ve düzenleme diyaloğu.
- `equipment_row_item.dart`: Tablodaki her bir iş makinesi çalışma kaydını temsil eden satır bileşeni.
