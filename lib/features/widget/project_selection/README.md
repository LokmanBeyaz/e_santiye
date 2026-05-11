# Proje Seçim Bileşenleri

Kullanıcının işlem yapacağı projeyi seçtiği ekranda kullanılan ortak bileşenler.

## Yapılan Değişiklikler
- `project_selection_view.dart` içindeki UI blokları bağımsız widget'lara taşındı.

## Eklenen/Güncellenen Dosyalar
- `project_grid_list.dart`: Projelerin responsive grid yapısında listelendiği bileşen.
- `project_selection_action_button.dart`: "Projeye Git" butonu ve loading state yönetimi.
- `project_selection_empty_state.dart`: Proje bulunamadığında gösterilen uyarı ekranı.

## Mimari Kararlar ve Teknik Gerekçe
- **MVVM Isolation:** View katmanındaki mantıksal kontroler alt bileşenlere dağıtılarak ana ekranın (View) sadece iskeletten sorumlu olması sağlandı.
- **Master Level Responsive:** Grid yapısı mobil, tablet ve desktop için optimize edildi.
