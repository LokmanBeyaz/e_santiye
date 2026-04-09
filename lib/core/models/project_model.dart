import 'package:e_santiye/core/models/report/daily_report_model.dart';

class ProjectModel {
  final int projeId;
  final int anaFirmaId;
  final String? anaFirmaTanim;
  final String? projeGuid;
  final String? projeKod;
  final String? projeTanim;
  final int? toplamGun;
  final int? kalanGun;
  final int? gecenGun;
  final String? basTarih;
  final String? bitTarih;
  final int? aktif;
  final int? il;
  final int? ilce;
  final String? ilAd;
  final String? ilceAd;
  final List<ProjectFile>? files;
  final DailyReportModel? gunlukRapor;

  ProjectModel({
    required this.projeId,
    required this.anaFirmaId,
    this.anaFirmaTanim,
    this.projeGuid,
    this.projeKod,
    this.projeTanim,
    this.toplamGun,
    this.kalanGun,
    this.gecenGun,
    this.basTarih,
    this.bitTarih,
    this.aktif,
    this.il,
    this.ilce,
    this.ilAd,
    this.ilceAd,
    this.files,
    this.gunlukRapor,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      projeId: json['projeId'] as int,
      anaFirmaId: json['anaFirmaId'] as int,
      anaFirmaTanim: json['anaFirmaTanim']?.toString(),
      projeGuid: json['projeGuid']?.toString(),
      projeKod: json['projeKod']?.toString(),
      projeTanim: json['projeTanim']?.toString(),
      toplamGun: json['toplamGun'] as int?,
      kalanGun: json['kalanGun'] as int?,
      gecenGun: json['gecenGun'] as int?,
      basTarih: json['basTarih']?.toString(),
      bitTarih: json['bitTarih']?.toString(),
      aktif: json['aktif'] as int?,
      il: json['il'] as int?,
      ilce: json['ilce'] as int?,
      ilAd: json['ilAd']?.toString(),
      ilceAd: json['ilceAd']?.toString(),
      files: json['files'] != null
          ? (json['files'] as List<dynamic>)
                .map((e) => ProjectFile.fromJson(e as Map<String, dynamic>))
                .toList()
          : null,
      gunlukRapor: json['gunlukRapor'] != null
          ? DailyReportModel.fromJson(
              json['gunlukRapor'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'projeId': projeId,
      'anaFirmaId': anaFirmaId,
      'anaFirmaTanim': anaFirmaTanim,
      'projeGuid': projeGuid,
      'projeKod': projeKod,
      'projeTanim': projeTanim,
      'toplamGun': toplamGun,
      'kalanGun': kalanGun,
      'gecenGun': gecenGun,
      'basTarih': basTarih,
      'bitTarih': bitTarih,
      'aktif': aktif,
      'il': il,
      'ilce': ilce,
      'ilAd': ilAd,
      'ilceAd': ilceAd,
      'files': files?.map((e) => e.toJson()).toList(),
      'gunlukRapor': gunlukRapor?.toJson(),
    };
  }
}

class ProjectFile {
  final int fileId;
  final String? fileName;
  final String? fileUrl;
  final int? projeId;

  ProjectFile({
    required this.fileId,
    this.fileName,
    this.fileUrl,
    this.projeId,
  });

  factory ProjectFile.fromJson(Map<String, dynamic> json) {
    return ProjectFile(
      fileId: json['fileId'] as int,
      fileName: json['fileName']?.toString(),
      fileUrl: json['fileUrl']?.toString(),
      projeId: json['projeId'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fileId': fileId,
      'fileName': fileName,
      'fileUrl': fileUrl,
      'projeId': projeId,
    };
  }
}
