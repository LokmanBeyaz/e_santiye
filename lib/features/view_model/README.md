# ViewModeller (State Management Layer) 🧠⚡

Bu dizin, uygulamanın iş mantığını ve durum yönetimini (State Management) barındırır. UI katmanı ile Veri katmanı (Services/Models) arasındaki köprüdür.

## Mimari Kararlar
- **UI Bağımsızlığı:** ViewModels katmanı hiçbir "Material" veya "Cupertino" widget'ına bağımlı olmamalıdır (Pure Dart).
- **Hata Yönetimi:** Servislerden gelen hatalar burada yakalanır ve View'ın anlayacağı formatta bir "UI State" nesnesine dönüştürülür.
- **Test Edilebilirlik:** İş mantığı UI'dan ayrıldığı için kolayca birim (Unit) testi yazılabilir.

## Klasör Yapısı
- **`/report`**: Raporlama modülünün durum yönetimi.
- **`daily_report_view_model.dart`**: Rapor ekranının logic merkezi.

## Geliştirme Kuralları
1. ViewModel'ler state değişikliklerini bildirmek için kullanılan kütüphaneye (Provider/Riverpod/Bloc) tam uyumlu olmalıdır.
2. Veri yükleme işlemleri sırasında `isLoading` gibi durumlar merkezi olarak yönetilmelidir.
