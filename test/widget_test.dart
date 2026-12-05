import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view_model/login/login_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConstants', () {
    test('uses configurable placeholder API base URL by default', () {
      expect(AppConstants.apiBaseUrl, 'https://api.example.com/api');
      expect(AppConstants.docBaseUrl, 'https://docs.example.com/');
      expect(AppConstants.loginEndpoint, endsWith('/Authentication/login'));
    });
  });

  group('LoginRequestModel', () {
    test('serializes credentials to expected API keys', () {
      final model = LoginRequestModel(username: 'site_engineer', password: 'secret');
      expect(model.toJson(), {
        'kullaniciAdi': 'site_engineer',
        'kullaniciSifre': 'secret',
      });
    });
  });

  group('ReportImageModel', () {
    test('normalizes duplicated document host prefix from API response', () {
      const base = AppConstants.docBaseUrl;
      final model = ReportImageModel.fromJson({
        'fileId': 12,
        'fileName': 'concrete_pour.jpg',
        'fileKategori': 'Beton',
        'projeId': 5,
        'fileUrlGoster': '$base${base}uploads/concrete_pour.jpg',
      });

      expect(model.fileId, 12);
      expect(model.kategori, 'Beton');
      expect(model.fileUrlGoster, '${base}uploads/concrete_pour.jpg');
    });
  });

  group('LoginViewModel', () {
    test('toggles password visibility and notifies listeners', () {
      final vm = LoginViewModel();
      var notified = 0;
      vm.addListener(() => notified++);

      expect(vm.isPasswordVisible, isFalse);
      vm.togglePasswordVisibility();
      expect(vm.isPasswordVisible, isTrue);
      expect(notified, 1);
    });
  });
}
