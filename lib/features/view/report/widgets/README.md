# Rapor Bileşenleri (Report Widgets) Değişiklik Günlüğü

Bu klasör altındaki görsel yönetim bileşenleri, kullanıcının talepleri doğrultusunda Material Design 3 standartlarına ve premium SaaS kullanıcı deneyimine (UX/UI) göre tamamen yeniden yapılandırılmıştır.

## Yapılan Değişikliklerin Özeti
1. **Görsel Yükleme Paneli Diyaloğa Dönüştürüldü**: Eski alt sayfa (`BottomSheet`) yapısı kaldırılarak yerine premium, turuncu uygulama renk temasına (`AppColors.primary`) sahip `ReportImageUploadDialog` entegre edilmiştir.
2. **Robust İzin Yönetimi (iOS & Android)**: Görsel yükleme işlemi öncesinde, hem Android (API 33+ için `Permission.photos`, eski sürümler için `Permission.storage`) hem de iOS için sistem izinlerinin verilip verilmediği `permission_handler` ile denetlenmektedir. İzin verilmemişse dinamik sistem izin penceresi açılır, kalıcı olarak reddedilmişse kullanıcıya SnackBar ile yönlendirme sunulur.
3. **Kategori Bazlı Görsel Tablosu**: Görsel tablosu (`ReportImageTable`), görselleri kategorilerine göre gruplayan ve her kategoriyi şık açılır-kapanır paneller (`CategoryGroupWidget`) halinde sunan yeni bir yapıya kavuşturulmuştur.
4. **Kategoriye Özel Ekleme Uçları**: Her kategori satırının yanına hızlı resim eklemeyi sağlayan bir `+` butonu yerleştirilerek doğrudan o kategori adına odaklı görsel ekleme akışı kurulmuştur.
5. **Çoklu Silme Yetenekleri**:
   - **Tekil Resim Silme**: Her resim kartının sağ üst köşesine hızlı silme/kapatma butonu yerleştirilmiştir.
   - **Kategori Bazlı Silme**: Kategori satırının en sağındaki çöp kutusuna tıklandığında, o kategorideki tüm resimleri sırayla sunucudan kaldıran asenkron silme akışı yerleştirilmiştir.

## Eklenen / Güncellenen Dosyalar Listesi
* **Yeni Dosya**: `lib/features/view/report/widgets/report_image_upload_dialog.dart`
  - Özel kesikli çizgili (`DashedBorderPainter`) görsel seçim alanı, kategori girdisi ve robust sistem galeri izin kontrollerini barındıran premium diyalog penceresi.
* **Güncellenen Dosya**: `lib/features/view/report/widgets/report_image_table.dart`
  - Kategorilere göre gruplamalı görsel listesi ve yatayda kaydırılabilir şık görsel önizleme kartları tasarımı.
* **Kaldırılan Dosya**: `lib/features/view/report/widgets/report_image_bottom_sheet.dart` (Artık kullanılmadığı için importları temizlendi.)

## Mimari ve Tasarım Kararlarının Teknik Gerekçesi
* **MVVM İzolasyonu**: Diyalog ve tablo üzerinden tetiklenen tüm veri değişimleri, API istekleri ve state güncellemeleri doğrudan `DailyReportViewModel` katmanına delege edilmiştir. UI katmanında hiçbir iş mantığı (business logic) barındırılmamıştır.
* **İzin Önceliği (UX/UI)**: Cihazlarda galeriye erişim sağlanmadan önce izin istenmesi işletim sistemi kararlılığı (crash önleme) ve App Store/Google Play Store politika uyumluluğu için zorunludur. Çift katmanlı (fallback) izin yapısıyla maksimum cihaz uyumluluğu hedeflenmiştir.
* **Custom Dashed Painter**: Harici bir kütüphane bağımlılığına ihtiyaç duymadan, Flutter'ın `CustomPainter` API'si kullanılarak yüksek performanslı ve çözünürlükten bağımsız kesikli sınır çizgisi çizilmiştir.
* **Asenkron Güvenlik**: Sayfa veya tablo unmount olduğunda (`context.mounted` kontrolü), asenkron API yükleme ve silme süreçlerinin yarıda kalmaması ve arayüzde donma oluşmaması adına local dialog context'leri (`loadingCtx`) üzerinden yükleme barları yönetilmiştir.
