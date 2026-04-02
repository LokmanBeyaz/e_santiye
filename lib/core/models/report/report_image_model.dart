class ReportImageModel {
  final String? category;
  final List<String>? imageUrls;
  final String? description;
  final String? date;

  ReportImageModel({
    this.category,
    this.imageUrls,
    this.description,
    this.date,
  });

  factory ReportImageModel.fromJson(Map<String, dynamic> json) {
    return ReportImageModel(
      category: json['category'],
      imageUrls: json['imageUrls'] != null
          ? List<String>.from(json['imageUrls'])
          : null,
      description: json['description'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'imageUrls': imageUrls,
      'description': description,
      'date': date,
    };
  }
}
