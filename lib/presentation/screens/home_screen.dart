import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['All', 'Beef Burger', 'Chicken Burger', 'Classic'];

  // ১. এখানে আমরা প্রোডাক্টের ডেটাগুলো একটি লিস্ট আকারে রাখলাম
  final List<Product> _products = [
    Product(
      id: '1',
      title: 'Cheeseburger',
      subtitle: "Wendy's Burger",
      rating: '4.9',
      price: 8.24,
      deliveryTime: '26 mins',
      description: "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773072075749-cf02e301-33f9-4eb4-b791-07144df49c39.png',
    ),
    Product(
      id: '2',
      title: 'Hamburger',
      subtitle: 'Veggie Burger',
      rating: '4.8',
      price: 9.99,
      deliveryTime: '14 mins',
      description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073196731-801af4cf-701f-46ea-bc48-71d28343db6d.png',
    ),
    Product(
      id: '3',
      title: 'Chicken Burger',
      subtitle: 'Veggie Burger',
      rating: '4.8',
      price: 9.99,
      deliveryTime: '14 mins',
      description: "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      imageUrl: 'https://image2url.com/r2/default/images/1773073884635-f78a3350-9536-4d5f-9618-0426a26634d1.png', // আপনার অন্য বার্গারের লিংক থাকলে এখানে দিবেন
    ),
    Product(
      id: '4',
      title: 'Fried Chicken Burger',
      subtitle: 'Veggie Burger',
      rating: '4.8',
      price: 9.99,
      deliveryTime: '14 mins',
      description: "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073920818-068d9a1c-b96f-4c4c-8446-95393327d736.png', // আপনার অন্য বার্গারের লিংক থাকলে এখানে দিবেন
    ),
    Product(
      id: '5',
      title: 'Wendy Burger',
      subtitle: 'Veggie Burger',
      rating: '4.8',
      price: 9.99,
      deliveryTime: '14 mins',
      description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073196731-801af4cf-701f-46ea-bc48-71d28343db6d.png',
    ),
    Product(
      id: '6',
      title: 'Hamburger',
      subtitle: 'Veggie Burger',
      rating: '4.8',
      price: 9.99,
      deliveryTime: '14 mins',
      description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073884635-f78a3350-9536-4d5f-9618-0426a26634d1.png', // আপনার অন্য বার্গারের লিংক থাকলে এখানে দিবেন
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildSearchBar(),
              const SizedBox(height: 24),
              _buildCategories(),
              const SizedBox(height: 24),
              _buildProductGrid(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Foodoo',
              style: GoogleFonts.lobster(
                fontSize: 36,
                color: AppColors.textDark,
              ),
            ),
            const Text(
              'Order your favourite food!',
              style: TextStyle(fontSize: 16, color: AppColors.textLight),
            ),
          ],
        ),
        const CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=47'),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(color: AppColors.textLight),
                prefixIcon: const Icon(Icons.search, color: AppColors.textDark),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.tune, color: AppColors.white),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategoryIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                _categories[index],
                style: TextStyle(
                  color: isSelected ? AppColors.white : AppColors.textLight,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ২. GridView ঠিক করা হলো
  Widget _buildProductGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.70,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: _products.length, // লিস্টে যতগুলো আইটেম আছে, ততগুলো কার্ড তৈরি হবে
      itemBuilder: (context, index) {
        final product = _products[index];

        return ProductCard(
          id: product.id,
          title: product.title,
          subtitle: product.subtitle,
          rating: product.rating,
          imageUrl: product.imageUrl,
          onTap: () {
            // নেভিগেশন যোগ করা হলো
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailsScreen(product: product),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      color: AppColors.primary,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 70,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(icon: const Icon(Icons.home_outlined, color: AppColors.white, size: 28), onPressed: () {}),
            IconButton(icon: const Icon(Icons.person_outline_rounded, color: AppColors.white, size: 28), onPressed: () {}),
            const SizedBox(width: 48),
            IconButton(icon: const Icon(Icons.chat_outlined, color: AppColors.white, size: 28), onPressed: () {}),
            IconButton(icon: const Icon(Icons.favorite_border, color: AppColors.white, size: 28), onPressed: () {}),
          ],
        ),
      ),
    );
  }
}

// ৩. প্রোডাক্টের ডেটা স্ট্রাকচার (Data Model)
class Product {
  final String id;
  final String title;
  final String subtitle;
  final String rating;
  final String imageUrl;
  final double price;
  final String description;
  final String deliveryTime;

  Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.deliveryTime,
  });
}