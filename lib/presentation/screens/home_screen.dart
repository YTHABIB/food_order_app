import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';
import 'profile_screen.dart';
import 'notification_screen.dart';
import 'chat_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['All', 'Beef Burger', 'Chicken Burger', 'Classic'];
  final Set<String> _favoriteIds = {};
  String _searchQuery = '';

  final List<Product> _products = [
    Product(
      id: '1',
      title: 'Cheeseburger',
      subtitle: "Wendy's Burger",
      rating: '4.7',
      price: 9.99,
      deliveryTime: '25 mins',
      description: "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773241731404-7593ceb7-d857-4893-8445-bda886f072b0.png',
      category: 'Beef Burger',
    ),
    Product(
      id: '2',
      title: 'Hamburger',
      subtitle: 'Veggie Burger',
      rating: '4.5',
      price: 8.99,
      deliveryTime: '30 mins',
      description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073196731-801af4cf-701f-46ea-bc48-71d28343db6d.png',
      category: 'Classic',
    ),
    Product(
      id: '3',
      title: 'Chicken Burger',
      subtitle: 'Grilled Burger',
      rating: '4.6',
      price: 7.99,
      deliveryTime: '29 mins',
      description: "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      imageUrl: 'https://image2url.com/r2/default/images/1773073884635-f78a3350-9536-4d5f-9618-0426a26634d1.png',
      category: 'Chicken Burger',
    ),
    Product(
      id: '4',
      title: 'Fried Chicken Burger',
      subtitle: 'Fried Chicken ',
      rating: '4.7',
      price: 5.99,
      deliveryTime: '24 mins',
      description: "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073920818-068d9a1c-b96f-4c4c-8446-95393327d736.png',
      category: 'Chicken Burger',
    ),
    Product(
      id: '5',
      title: 'Wendy Burger',
      subtitle: 'Cheese Burger',
      rating: '4.8',
      price: 6.99,
      deliveryTime: '15 mins',
      description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073196731-801af4cf-701f-46ea-bc48-71d28343db6d.png',
      category: 'Classic',
    ),
    Product(
      id: '6',
      title: 'Beef Burger',
      subtitle: 'Beef Burger',
      rating: '4.5',
      price: 4.99,
      deliveryTime: '18 mins',
      description: "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles.",
      imageUrl: 'https://image2url.com/r2/default/images/1773073884635-f78a3350-9536-4d5f-9618-0426a26634d1.png',
      category: 'Beef Burger',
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
        child: const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 32),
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
              'Foodgo',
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

        Row(
          children: [
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.notifications_none_outlined, color: AppColors.textDark, size: 28),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NotificationScreen()),
                    );
                  },
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: AppColors.primary, // লাল রঙ
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2), // দেখতে সুন্দর লাগার জন্য সাদা বর্ডার
                    ),
                  ),
                ),
              ],
            ),
          ],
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
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: AppColors.textLight),
                prefixIcon: Icon(Icons.search, color: AppColors.textDark),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 18),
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

  // GridView
  Widget _buildProductGrid() {
    final String selectedCategory = _categories[_selectedCategoryIndex];

    final List<Product> filteredProducts = _products.where((product) {
      final matchesCategory = selectedCategory == 'All' || product.category == selectedCategory;
      final matchesSearch = product.title.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    if (filteredProducts.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text(
            'No products found!',
            style: TextStyle(fontSize: 16, color: AppColors.textLight),
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.70,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts[index];

        return ProductCard(
          id: product.id,
          title: product.title,
          subtitle: product.subtitle,
          rating: product.rating,
          imageUrl: product.imageUrl,
          price: product.price,
          isFavorite: _favoriteIds.contains(product.id),
          onFavoriteTap: () {
            setState(() {
              if (_favoriteIds.contains(product.id)) {
                _favoriteIds.remove(product.id);
              } else {
                _favoriteIds.add(product.id);
              }
            });
          },
          onTap: () {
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
            IconButton(icon: const Icon(Icons.chat_outlined, color: AppColors.white, size: 28), onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatScreen()),);},),
            const SizedBox(width: 48),
            IconButton(icon: const Icon(Icons.favorite_border, color: AppColors.white, size: 28), onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => FavoritesScreen(allProducts: _products, favoriteIds: _favoriteIds, onToggleFavorite: (id) {setState(() {_favoriteIds.remove(id);});},),),);},),
            IconButton(icon: const Icon(Icons.person_outline_rounded, color: AppColors.white, size: 28), onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()),);},),
          ],
        ),
      ),
    );
  }
}

// Data Model
class Product {
  final String id;
  final String title;
  final String subtitle;
  final String rating;
  final String imageUrl;
  final double price;
  final String description;
  final String deliveryTime;
  final String category;

  Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.deliveryTime,
    required this.category,
  });
}