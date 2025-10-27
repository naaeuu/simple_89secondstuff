class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final String brand;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.brand,
  });

  static List<Product> get dummyProducts => [
        Product(id: '1', name: 'Vintage Denim Jacket', price: 125000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Jacket', brand: 'Levi\'s'),
        Product(id: '2', name: 'Oversized White Shirt', price: 85000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Shirt', brand: 'Uniqlo'),
        Product(id: '3', name: 'Black Cargo Pants', price: 110000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Pants', brand: 'Nike'),
        Product(id: '4', name: 'Striped Knit Sweater', price: 95000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Sweater', brand: 'Zara'),
        Product(id: '5', name: 'Crewneck Hoodie Black', price: 130000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Hoodie', brand: 'Champion'),
        Product(id: '6', name: 'Classic Baseball Cap', price: 75000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Hat', brand: 'Adidas'),
        Product(id: '7', name: 'Vintage Denim Jacket', price: 125000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Jacket', brand: 'Levi\'s'),
        Product(id: '8', name: 'Oversized White Shirt', price: 85000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Shirt', brand: 'Uniqlo'),
        Product(id: '9', name: 'Black Cargo Pants', price: 110000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Pants', brand: 'Nike'),
        Product(id: '10', name: 'Striped Knit Sweater', price: 95000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Sweater', brand: 'Zara'),
        Product(id: '11', name: 'Crewneck Hoodie Black', price: 130000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Hoodie', brand: 'Champion'),
        Product(id: '12', name: 'Classic Baseball Cap', price: 75000, imageUrl: 'https://picsum.photos/300/400?random=1', category: 'Hat', brand: 'Adidas'),
      ];
}