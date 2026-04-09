class ReportImageModel {
  final String? kategori;
  final String? aciklama;
  final List<String> gorselUrlleri;

  ReportImageModel({
    this.kategori,
    this.aciklama,
    this.gorselUrlleri = const [],
  });

  factory ReportImageModel.fromJson(Map<String, dynamic> json) {
    return ReportImageModel(
      kategori: json['kategori']?.toString() ?? json['category']?.toString(),
      aciklama: json['aciklama']?.toString() ?? json['description']?.toString(),
      gorselUrlleri: (json['gorselUrlleri'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          (json['imageUrls'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kategori': kategori,
      'aciklama': aciklama,
      'gorselUrlleri': gorselUrlleri,
    };
  }
}
