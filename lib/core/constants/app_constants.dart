import 'package:flutter/material.dart';

class AppConstants {
  const AppConstants._();

  // Border Radius (Base Values)
  static const double radiusS = 8.0;
  static const double radiusM = 16.0;
  static const double radiusL = 24.0;
  static const double radiusPill = 100.0;

  // Spacing
  static const double paddingL = 24.0;
  static const double paddingM = 20.0;
  static const double paddingS = 16.0;

  // Glassmorphism default
  static const double blurSigma = 15.0;
  static const double glassOpacity = 0.1;
  static const double glassBorderOpacity = 0.2;

  // Opacity Constants
  static const double opacityHigh = 0.9;
  static const double opacityMedium = 0.7;
  static const double opacityLow = 0.3;
  static const double opacityHint = 0.40;

  // API Configuration (override via `--dart-define=API_BASE_URL=...`)
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com/api',
  );
  static const String docBaseUrl = String.fromEnvironment(
    'DOC_BASE_URL',
    defaultValue: 'https://docs.example.com/',
  );

  // Authentication & Company/Project Endpoints
  static const String loginEndpoint = '$apiBaseUrl/Authentication/login';
  static const String generateNewTokenEndpoint =
      '$apiBaseUrl/Authentication/GenereteNewToken';
  static const String getProjectsByAnaFirmaIdEndpoint =
      '$apiBaseUrl/Proje/GetAllByAnaFirmaId';

  // Daily Report Module Endpoints
  static const String weatherSelectEndpoint = '$apiBaseUrl/HavaDurumTbl/Select';
  static const String personnelSelectEndpoint =
      '$apiBaseUrl/PersonelBaglantiTbl/Select';
  static const String machineSelectEndpoint =
      '$apiBaseUrl/IsMakineCalismaTbl/Select';
  static const String machineInsertOrUpdateEndpoint =
      '$apiBaseUrl/IsMakineCalismaTbl/InsertOrUpdate';
  static const String machineDeleteEndpoint =
      '$apiBaseUrl/IsMakineCalismaTbl/SoftDelete';
  static const String subcontractorSelectEndpoint =
      '$apiBaseUrl/TaseronPersonelCariBaglantiTbl/Select';
  static const String metrajRaporEndpoint =
      '$apiBaseUrl/MetrajGirisBaslikTbl/Rapor';

  // Personnel & Role Management Endpoints
  static const String rolesGetAllEndpoint = '$apiBaseUrl/GorevTbl/GetAll';
  static const String personnelListProcedureEndpoint =
      '$apiBaseUrl/PersonelTbl/GetListProcedure';
  static const String personnelInsertOrUpdateEndpoint =
      '$apiBaseUrl/PersonelTbl/InsertOrUpdate';
  static const String personnelBaglantiInsertEndpoint =
      '$apiBaseUrl/PersonelBaglantiTbl/InsertOrUpdate';
  static const String personnelBaglantiDeleteEndpoint =
      '$apiBaseUrl/PersonelBaglantiTbl/SoftDelete';

  // Subcontractor Management Endpoints
  static const String subcontractorCariListEndpoint =
      '$apiBaseUrl/CariKartTbl/GetAll?potansiyel=0';
  static const String subcontractorTasksEndpoint =
      '$apiBaseUrl/GorevTbl/GetAll';
  static const String subcontractorPersonnelSelectEndpoint =
      '$apiBaseUrl/TaseronPersonelTbl/Select';
  static const String subcontractorPersonnelInsertEndpoint =
      '$apiBaseUrl/TaseronPersonelTbl/InsertOrUpdate';
  static const String subcontractorPersonnelDeleteEndpoint =
      '$apiBaseUrl/TaseronPersonelTbl/SoftDelete';
  static const String subcontractorAssignmentInsertEndpoint =
      '$apiBaseUrl/TaseronPersonelCariBaglantiTbl/InsertOrUpdate';
  static const String subcontractorAssignmentDeleteEndpoint =
      '$apiBaseUrl/TaseronPersonelCariBaglantiTbl/SoftDelete';

  // Report Files Endpoints
  static const String reportFilesSelectEndpoint =
      '$apiBaseUrl/ProjeSantiyeGunlukFiles/GetFilesByKategori';
  static const String reportFilesDeleteEndpoint =
      '$apiBaseUrl/ProjeSantiyeGunlukFiles/hard-delete';
  static const String reportFilesUploadEndpoint =
      '$apiBaseUrl/ProjeSantiyeGunlukFiles/UploadFile';
}

class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFFFF5722);
  static const Color secondary = Color(0xFF455A64);
  static const Color tertiary = Color(0xFF009AD8);
  static const Color neutral = Color(0xFFF5F7F8);

  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color overlayColor = Colors.black;
}
