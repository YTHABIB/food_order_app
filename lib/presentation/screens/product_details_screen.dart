import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'home_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  // ওয়ার্নিং দূর করতে super.key ব্যবহার করা হলো
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  double _spicyLevel = 0.3;
  int _portion = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context), // onTap এর বদলে onPressed
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {}, // onTap এর বদলে onPressed
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Smooth Hero Animation Image
            Center(
              child: Hero(
                tag: 'product_image_${widget.product.id}', // Home page এর সাথে লিংক
                child: Image.network(
                  widget.product.imageUrl,
                  height: 250,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Title & Subtitle
            Text(
              '${widget.product.title} ${widget.product.subtitle}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 8),

            // Rating and Delivery Time
            Row(
              children: [
                const Icon(Icons.star, color: AppColors.star, size: 18),
                const SizedBox(width: 4),
                Text(
                  '${widget.product.rating}  —  ${widget.product.deliveryTime}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textLight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Description
            Text(
              widget.product.description,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textLight,
                height: 1.6, // লাইনের মাঝে স্পেস
              ),
            ),
            const SizedBox(height: 30),

            // Spicy and Portion Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Spicy Slider
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Spicy',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 8),
                      SliderTheme(
                        data: SliderThemeData(
                          trackHeight: 6,
                          activeTrackColor: AppColors.primary,
                          inactiveTrackColor: Colors.grey.shade200,
                          thumbColor: AppColors.primary,
                          overlayShape: SliderComponentShape.noOverlay,
                        ),
                        child: Slider(
                          value: _spicyLevel,
                          onChanged: (val) => setState(() => _spicyLevel = val),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Mild', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                          Text('Hot', style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 40),

                // Portion Controller
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Portion',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildPortionBtn(Icons.remove, () {
                          if (_portion > 1) setState(() => _portion--);
                        }),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            '$_portion',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        _buildPortionBtn(Icons.add, () {
                          setState(() => _portion++);
                        }),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),

      // Bottom Price & Order Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        color: Colors.white,
        child: Row(
          children: [
            // Price Box
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '\$${(widget.product.price * _portion).toStringAsFixed(2)}', // Portion অনুযায়ী দাম বাড়বে
                style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 16),
            // Order Now Button
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.textDark, // ডিজাইনের মত ডার্ক ব্রাউন
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'ORDER NOW',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Portion কমানো-বাড়ানোর বাটনের রিইউজেবল উইজেট
  Widget _buildPortionBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}