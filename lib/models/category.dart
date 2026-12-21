class Category {
  final String name;
  final String image;
  final String description;

  const Category({
    required this.name,
    required this.image,
    required this.description,
  });

  Category.fromJson(Map<String, dynamic> data)
    : name = data['strCategory'],
      image = data['strCategoryThumb'] ?? '',
      description = data['strCategoryDescription'] ?? '';
}
