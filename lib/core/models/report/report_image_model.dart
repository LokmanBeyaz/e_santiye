import 'package:e_santiye/core/constants/app_constants.dart';

class ReportImageModel {
  final int? fileId;
  final String? fileName;
  final String? fileKategori;
  final String? fileUrl;
  final int? projeId;
  final String? fileUrlGoster;
  final int? olusturanId;
  final String? olusturmaTarihi;
  final int? duzenleyenId;
  final String? duzenlemeTarihi;
  final List<String>? localPaths;

  // Backward-compatible getters
  String? get kategori => fileKategori;
  String? get aciklama => fileName;
  List<String> get gorselUrlleri => localPaths ?? [fileUrlGoster ?? ''];

  ReportImageModel({
    this.fileId,
    this.fileName,
    this.fileKategori,
    this.fileUrl,
    this.projeId,
    this.fileUrlGoster,
    this.olusturanId,
    this.olusturmaTarihi,
    this.duzenleyenId,
    this.duzenlemeTarihi,
    this.localPaths,
  });

  factory ReportImageModel.fromJson(Map<String, dynamic> json) {
    String? gosterUrl = json['fileUrlGoster']?.toString();
    if (gosterUrl != null) {
      final normalizedBase = AppConstants.docBaseUrl.endsWith('/')
          ? AppConstants.docBaseUrl
          : '${AppConstants.docBaseUrl}/';
      final duplicatePrefix = '$normalizedBase$normalizedBase';
      if (gosterUrl.startsWith(duplicatePrefix)) {
        gosterUrl = gosterUrl.replaceFirst(duplicatePrefix, normalizedBase);
      }
    }

    return ReportImageModel(
      fileId: json['fileId'] as int?,
      fileName: json['fileName']?.toString(),
      fileKategori: json['fileKategori']?.toString(),
      fileUrl: json['fileUrl']?.toString(),
      projeId: json['projeId'] as int?,
      fileUrlGoster: gosterUrl,
      olusturanId: json['olusturanId'] as int?,
      olusturmaTarihi: json['olusturmaTarihi']?.toString(),
      duzenleyenId: json['duzenleyenId'] as int?,
      duzenlemeTarihi: json['duzenlemeTarihi']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileId': fileId,
      'fileName': fileName,
      'fileKategori': fileKategori,
      'fileUrl': fileUrl,
      'projeId': projeId,
      'fileUrlGoster': fileUrlGoster,
      'olusturanId': olusturanId,
      'olusturmaTarihi': olusturmaTarihi,
      'duzenleyenId': duzenleyenId,
      'duzenlemeTarihi': duzenlemeTarihi,
    };
  }
}
