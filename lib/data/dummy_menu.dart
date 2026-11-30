import '../models/menu_item.dart';

const String _u = 'https://images.unsplash.com/';

const List<String> menuCategories = ['Semua', 'Kopi', 'Non-Kopi', 'Makanan'];

const List<MenuItem> dummyMenu = [
  MenuItem(
    id: 1,
    name: 'Kopi Susu Gula Aren',
    category: 'Kopi',
    description: 'Espresso, susu segar, dan gula aren.',
    price: 22000,
    rating: 4.8,
    imageUrl: '${_u}photo-1461023058943-07fcbe16d735?w=500',
  ),
  MenuItem(
    id: 2,
    name: 'Americano',
    category: 'Kopi',
    description: 'Espresso klasik dengan air panas.',
    price: 18000,
    rating: 4.5,
    imageUrl: '${_u}photo-1514432324607-a09d9b4aefdd?w=500',
  ),
  MenuItem(
    id: 3,
    name: 'Cappuccino',
    category: 'Kopi',
    description: 'Espresso dengan foam susu lembut.',
    price: 25000,
    rating: 4.7,
    imageUrl: '${_u}photo-1572442388796-11668a67e53d?w=500',
  ),
  MenuItem(
    id: 4,
    name: 'Matcha Latte',
    category: 'Non-Kopi',
    description: 'Matcha premium dengan susu creamy.',
    price: 27000,
    rating: 4.6,
    imageUrl: '${_u}photo-1515823064-d6e0c04616a7?w=500',
  ),
  MenuItem(
    id: 5,
    name: 'Coklat Panas',
    category: 'Non-Kopi',
    description: 'Coklat pekat hangat dengan marshmallow.',
    price: 24000,
    rating: 4.4,
    imageUrl: '${_u}photo-1542990253-0d0f5be5f0ed?w=500',
  ),
  MenuItem(
    id: 6,
    name: 'Croissant Butter',
    category: 'Makanan',
    description: 'Croissant renyah dengan butter premium.',
    price: 20000,
    rating: 4.5,
    imageUrl: '${_u}photo-1555507036-ab1f4038808a?w=500',
  ),
  MenuItem(
    id: 7,
    name: 'Pisang Goreng Keju',
    category: 'Makanan',
    description: 'Pisang goreng dengan keju dan coklat.',
    price: 17000,
    rating: 4.3,
    imageUrl: '${_u}photo-1567620905732-2d1ec7ab7445?w=500',
  ),
  MenuItem(
    id: 8,
    name: 'Es Teh Lemon',
    category: 'Non-Kopi',
    description: 'Teh segar dengan perasan lemon.',
    price: 15000,
    rating: 4.2,
    imageUrl: '${_u}photo-1556679343-c7306c1976bc?w=500',
  ),
];