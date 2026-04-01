/// [AssetsConstants] - Uygulama genelinde kullanılan varlıkların merkezi yönetim sınıfı.
///
/// Neden?
/// Dosya yollarını (String) kodun her yerine dağıtmak ("magic strings") yerine,
/// tek bir noktadan yöneterek hata payını sıfıra indiririz ve kodun okunabilirliğini artırırız.
class AssetsConstants {
  // Constructor'ı private yaparak bu sınıfın instance oluşturulmasını engelliyoruz.
  const AssetsConstants._();

  // Root dizin
  static const String _imagePath = 'assets/image';

  // Images
  static const String logo = '$_imagePath/logo.png';
  static const String logo1 = '$_imagePath/logo1.png';

  static const String backgroundImage = '$_imagePath/background_image.png';
}
