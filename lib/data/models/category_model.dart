class Category {
  final String id;
  final String name;
  final String imageUrl;

  Category({required this.id, required this.name, required this.imageUrl});

  static List<Category> get dummyCategories => [
        Category(id: '1', name: 'Clothes', imageUrl: 'https://picsum.photos/300/200?random=10'),
        Category(id: '2', name: 'Hoodies', imageUrl: 'https://picsum.photos/300/200?random=11'),
        Category(id: '3', name: 'Pants', imageUrl: 'https://picsum.photos/300/200?random=12'),
        Category(id: '4', name: 'Jackets', imageUrl: 'https://picsum.photos/300/200?random=13'),
        Category(id: '5', name: 'Crewnecks', imageUrl: 'https://picsum.photos/300/200?random=14'),
        Category(id: '6', name: 'Hats', imageUrl: 'https://picsum.photos/300/200?random=15'),
      ];
}