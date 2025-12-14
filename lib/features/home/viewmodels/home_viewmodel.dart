import 'package:flutter/material.dart';
import '../models/product.dart';

class HomeViewModel extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  List<Category> _categories = [];
  bool _isLoading = false;
  String? _selectedCategory;

  List<Product> get products => _selectedCategory == null 
      ? _products 
      : _filteredProducts;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get selectedCategory => _selectedCategory;

  HomeViewModel() {
    fetchData();
  }

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate API

    _categories = [
      Category(id: '1', name: 'Eyeglasses', icon: Icons.visibility),
      Category(id: '2', name: 'Sunglasses', icon: Icons.wb_sunny),
      Category(id: '3', name: 'Accessories', icon: Icons.watch),
    ];

    _products = [
      // Sunglasses
      Product(
        id: '1',
        name: 'Ray-Ban Aviator',
        description: 'Classic Aviator sunglasses with gold frame and green lenses.',
        price: 150.0,
        imageUrl: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Gold', 'Silver', 'Black'],
        rating: 4.8,
      ),
      Product(
        id: '2',
        name: 'Oakley Holbrook',
        description: 'Timeless, classic design fused with modern Oakley technology.',
        price: 130.0,
        imageUrl: 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Matte Black', 'Tortoise'],
        rating: 4.6,
      ),
      Product(
        id: '3',
        name: 'Prada PR 01VS',
        description: 'Luxury sunglasses with premium acetate frames.',
        price: 320.0,
        imageUrl: 'https://images.unsplash.com/photo-1574258495973-f010dfbb5371?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Black', 'Brown'],
        rating: 4.9,
      ),
      Product(
        id: '4',
        name: 'Gucci GG0061S',
        description: 'Sophisticated sunglasses with iconic logo details.',
        price: 380.0,
        imageUrl: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Black', 'Gold'],
        rating: 4.7,
      ),
      Product(
        id: '5',
        name: 'Tom Ford FT539',
        description: 'Elegant aviator-style sunglasses with metal frames.',
        price: 350.0,
        imageUrl: 'https://images.unsplash.com/photo-1572635196243-9c02a0c5a5e0?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Gold', 'Silver'],
        rating: 4.8,
      ),
      Product(
        id: '6',
        name: 'Versace VE4365',
        description: 'Bold design with Medusa logo and premium materials.',
        price: 290.0,
        imageUrl: 'https://images.unsplash.com/photo-1556306535-38febf6782e7?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Black', 'Tortoise'],
        rating: 4.6,
      ),
      Product(
        id: '15',
        name: 'Maui Jim Breakwall',
        description: 'Polarized lenses with superior clarity and protection.',
        price: 220.0,
        imageUrl: 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Matte Black', 'Tortoise'],
        rating: 4.7,
      ),
      Product(
        id: '16',
        name: 'Persol 714',
        description: 'Iconic Steve McQueen sunglasses with handcrafted details.',
        price: 310.0,
        imageUrl: 'https://images.unsplash.com/photo-1572635196243-9c02a0c5a5e0?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Havana', 'Black'],
        rating: 4.8,
      ),
      Product(
        id: '17',
        name: 'Costa Del Mar Fantail',
        description: 'Premium polarized sunglasses for water sports.',
        price: 200.0,
        imageUrl: 'https://images.unsplash.com/photo-1574258495973-f010dfbb5371?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Black', 'Blue'],
        rating: 4.6,
      ),
      Product(
        id: '18',
        name: 'Bulgari BV6001',
        description: 'Luxury Italian sunglasses with distinctive design.',
        price: 450.0,
        imageUrl: 'https://images.unsplash.com/photo-1556306535-38febf6782e7?w=800&q=90',
        category: 'Sunglasses',
        colors: ['Black', 'Gold'],
        rating: 4.9,
      ),
      // Eyeglasses
      Product(
        id: '7',
        name: 'Tom Ford Blue Block',
        description: 'Stylish eyeglasses with blue light blocking technology.',
        price: 280.0,
        imageUrl: 'https://images.unsplash.com/photo-1591076482161-42ce6da69f67?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Havana'],
        rating: 4.7,
      ),
      Product(
        id: '8',
        name: 'Persol PO3007V',
        description: 'Iconic optical frames handmade in Italy.',
        price: 240.0,
        imageUrl: 'https://images.unsplash.com/photo-1577803645773-f96470509666?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Tortoise', 'Black'],
        rating: 4.8,
      ),
      Product(
        id: '9',
        name: 'Ray-Ban RB2140',
        description: 'Classic Wayfarer style in optical version.',
        price: 160.0,
        imageUrl: 'https://images.unsplash.com/photo-1574258495973-f010dfbb5371?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Tortoise', 'Red'],
        rating: 4.6,
      ),
      Product(
        id: '10',
        name: 'Warby Parker Haskell',
        description: 'Modern round frames with acetate construction.',
        price: 95.0,
        imageUrl: 'https://images.unsplash.com/photo-1591076482161-42ce6da69f67?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Tortoise', 'Crystal'],
        rating: 4.5,
      ),
      Product(
        id: '11',
        name: 'Oliver Peoples Gregory Peck',
        description: 'Vintage-inspired frames with premium materials.',
        price: 420.0,
        imageUrl: 'https://images.unsplash.com/photo-1577803645773-f96470509666?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Havana', 'Black'],
        rating: 4.9,
      ),
      Product(
        id: '12',
        name: 'Maui Jim Peahi',
        description: 'Premium frames with SuperThin Glass lenses.',
        price: 270.0,
        imageUrl: 'https://images.unsplash.com/photo-1591076482161-42ce6da69f67?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Tortoise'],
        rating: 4.7,
      ),
      Product(
        id: '13',
        name: 'Dior SoReal',
        description: 'Futuristic design with lightweight titanium frames.',
        price: 450.0,
        imageUrl: 'https://images.unsplash.com/photo-1572635196243-9c02a0c5a5e0?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Silver'],
        rating: 4.8,
      ),
      Product(
        id: '14',
        name: 'Chanel CH4185',
        description: 'Luxury frames with iconic double C logo.',
        price: 520.0,
        imageUrl: 'https://images.unsplash.com/photo-1556306535-38febf6782e7?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Gold'],
        rating: 4.9,
      ),
      Product(
        id: '19',
        name: 'Ray-Ban Clubmaster',
        description: 'Vintage-inspired browline frames with modern comfort.',
        price: 180.0,
        imageUrl: 'https://images.unsplash.com/photo-1591076482161-42ce6da69f67?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Tortoise', 'Havana'],
        rating: 4.7,
      ),
      Product(
        id: '20',
        name: 'Moscot Lemtosh',
        description: 'Classic New York style with timeless appeal.',
        price: 260.0,
        imageUrl: 'https://images.unsplash.com/photo-1577803645773-f96470509666?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Tortoise', 'Black', 'Crystal'],
        rating: 4.8,
      ),
      Product(
        id: '21',
        name: 'Lindberg Air Titanium',
        description: 'Ultra-lightweight titanium frames from Denmark.',
        price: 480.0,
        imageUrl: 'https://images.unsplash.com/photo-1591076482161-42ce6da69f67?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Titanium', 'Black', 'Brown'],
        rating: 4.9,
      ),
      Product(
        id: '22',
        name: 'Cutler and Gross 0821',
        description: 'British craftsmanship with contemporary design.',
        price: 340.0,
        imageUrl: 'https://images.unsplash.com/photo-1577803645773-f96470509666?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Tortoise'],
        rating: 4.7,
      ),
      Product(
        id: '23',
        name: 'Mykita Mylon',
        description: '3D-printed frames with German engineering precision.',
        price: 390.0,
        imageUrl: 'https://images.unsplash.com/photo-1591076482161-42ce6da69f67?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Black', 'Grey', 'Tortoise'],
        rating: 4.8,
      ),
      Product(
        id: '24',
        name: 'Silhouette TMA',
        description: 'Rimless frames with minimalist elegance.',
        price: 320.0,
        imageUrl: 'https://images.unsplash.com/photo-1577803645773-f96470509666?w=800&q=90',
        category: 'Eyeglasses',
        colors: ['Titanium', 'Black', 'Brown'],
        rating: 4.6,
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  void filterByCategory(String? categoryName) {
    _selectedCategory = categoryName;
    if (categoryName == null) {
      _filteredProducts = [];
    } else {
      _filteredProducts = _products
          .where((product) => product.category == categoryName)
          .toList();
    }
    notifyListeners();
  }
}
