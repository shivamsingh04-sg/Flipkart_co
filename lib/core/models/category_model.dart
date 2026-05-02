/// Category model for product categorization.
/// [Firestore] integration: Will map to categories/{categoryId} collection.
class CategoryModel {
  final String id;
  final String name;
  final String? imageUrl;
  final String? parentId;

  const CategoryModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.parentId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String?,
      parentId: json['parentId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'imageUrl': imageUrl, 'parentId': parentId};
  }
}
