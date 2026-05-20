# Servisler (External Communication Layer) 🌐🔄

Bu dizin, uygulamanın dış dünya (API, Firebase, Veritabanı) ile olan tüm iletişimini yönetir.

## Mimari Kararlar
- **Tek Sorumluluk:** Her servis yalnızca belirli bir veri grubundan (örn: Raporlar veya Kullanıcılar) sorumludur.
- **Hata Yönetimi (Try-Catch):** Tüm network işlemleri try-catch metotları ile sarmalanır ve kullanıcıya anlamlı hata mesajları döner.
- **Soyutlama:** Servisler, ViewModel katmanına sadece gerekli datayı döner, ham response nesnelerini döndürmez.

## Klasör Yapısı
- **`project_service.dart`**: Proje listeleme ve raporlama işlemleri.
- **`weather_service.dart`**: (10.04.2026) Merkezi API üzerinden hava durumu verilerini çeker.
- **`personnel_service.dart`**: (27.04.2026) Personel ekleme, güncelleme ve liste (procedure) çekme yetenekleri eklendi.
- **`api_service.dart`**: Genel HTTP isteklerini yöneten merkezi servis.

## Değişiklik Günlüğü (18.05.2026)
- **Güncelleme (IsMakineCalismaTbl/SoftDelete):** `MachineService` içindeki `deleteMachine` metodunda HTTP metodu `GET` yerine `DELETE` olarak güncellendi.
- **Mimari Gerekçe:** API standardına tam uyum sağlamak ve silme işlemlerinin API sunucusu tarafından reddedilmesini (405 Method Not Allowed) engellemek amacıyla `http.delete` yapısına geçilmiştir. Başarı durumu kontrolü `200` ve `201` HTTP statü kodlarını kapsayacak şekilde genişletilmiştir.

## Değişiklik Günlüğü (27.04.2026)
- **Güncelleme:** `PersonnelService` sınıfına `getRoles`, `getPersonnelListProcedure` ve `insertOrUpdatePersonnel` metodları eklendi.
- **Entegrasyon:** `PersonnelModel` ve `RoleModel` yapıları yeni API JSON formatlarına göre güncellendi/oluşturuldu.
