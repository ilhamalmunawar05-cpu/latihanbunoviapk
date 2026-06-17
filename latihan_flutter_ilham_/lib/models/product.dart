class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String emoji;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
    required this.category,
  });
}

final List<Product> dummyProducts = [
  const Product(
    id: '1',
    name: 'Royal Canin Puppy',
    description: 'Makanan lengkap untuk anak anjing, mendukung pertumbuhan dan daya tahan tubuh.',
    price: 225000,
    emoji: '🐶',
    category: 'Makanan Anjing',
  ),
  const Product(
    id: '2',
    name: 'Whiskas Salmon',
    description: 'Makanan kucing premium dengan rasa salmon dan tekstur lembut.',
    price: 89000,
    emoji: '🐱',
    category: 'Makanan Kucing',
  ),
  const Product(
    id: '3',
    name: 'Camilan Anjing Crunch',
    description: 'Snack renyah untuk anjing, cocok sebagai hadiah atau pelatihan.',
    price: 45000,
    emoji: '🍖',
    category: 'Camilan',
  ),
  const Product(
    id: '4',
    name: 'Makanan Kucing Grain Free',
    description: 'Formula bebas gandum untuk pencernaan sehat dan bulu berkilau.',
    price: 150000,
    emoji: '🐈',
    category: 'Makanan Kucing',
  ),
  const Product(
    id: '5',
    name: 'Vitamin Multivitamin Hewan',
    description: 'Suplemen lengkap untuk menjaga stamina dan kesehatan harian peliharaan.',
    price: 78000,
    emoji: '💊',
    category: 'Vitamin',
  ),
  const Product(
    id: '6',
    name: 'Biskuit Catnip',
    description: 'Camilan lezat untuk kucing dengan aroma catnip yang disukai.',
    price: 56000,
    emoji: '😺',
    category: 'Camilan',
  ),
  const Product(
    id: '7',
    name: 'Makanan Anjing Protein Tinggi',
    description: 'Kaya protein untuk anjing aktif dan berenergi tinggi.',
    price: 210000,
    emoji: '🥩',
    category: 'Makanan Anjing',
  ),
  const Product(
    id: '8',
    name: 'Treat Kucing Salmon',
    description: 'Treat sehat dengan rasa salmon favorit kucing.',
    price: 41000,
    emoji: '🐟',
    category: 'Camilan',
  ),
];