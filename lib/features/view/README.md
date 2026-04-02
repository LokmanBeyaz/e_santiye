# Görünümler (UI Layer) 🎨📱

Bu dizin, uygulamanın tüm ekranlarını (Screens) ve bu ekranlara özel UI bileşenlerini barındırır.

## Mimari Kararlar
- **State-Agnostic UI:** View katmanı durumu yönetmez, sadece ViewModel'den gelen durumu yansıtır.
- **Responsive Tasarım:** Her ekran en azından telefon ve tablet modlarını destekler.
- **Temizlik:** UI dosyaları Business Logic (İş Mantığı) içermez.

## Klasör Yapısı
- **`/report`**: Günlük rapor girişi ve görüntüleme ekranları.
- **`/widgets`**: Ekrana özel parçalanmış küçük bileşenler.

## Geliştirme Kuralları
1. Tek bir dosya **250 satır** limitini aşarsa mutlaka alt parçalara bölünmelidir.
2. CSS benzeri "Hard-coded" değer kullanımından kaçınılmalı, `context.colors` ve merkezi tema kullanılmalıdır.
