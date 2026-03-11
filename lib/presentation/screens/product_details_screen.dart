import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'home_screen.dart';
import 'payment_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  double _spicyLevel = 0.3;
  int _portion = 1;

  final List<Map<String, String>> toppings = [
    {'name': 'Tomato', 'image': 'https://image2url.com/r2/default/images/1773242155850-8f25e6aa-77a5-48a2-9fba-d23ec19ecadd.png'},
    {'name': 'Onions', 'image': 'https://image2url.com/r2/default/images/1773242259874-05202ca9-5396-436e-85e9-aa562a6b9fa6.png'},
    {'name': 'Pickles', 'image': 'https://image2url.com/r2/default/images/1773242194142-bb9bd2ec-98a6-431f-88c9-c634dadc87b7.png'},
    {'name': 'Bacons', 'image': 'https://image2url.com/r2/default/images/1773242228383-26602ded-f5e4-4584-a4ae-ae0206853b8c.png'},
  ];

  final List<Map<String, String>> sideOptions = [
    {'name': 'Fries', 'image': 'https://image2url.com/r2/default/images/1773242368282-1dd569a8-1ff8-4e38-abdf-7ce678084360.png'},
    {'name': 'Coleslaw', 'image': 'https://image2url.com/r2/default/images/1773242386953-064bda79-2ee4-4d73-8f46-35e4d4e30299.png'},
    {'name': 'Salad', 'image': 'https://image2url.com/r2/default/images/1773242403295-6e0c3fff-9b56-44bd-ae4d-2353208b82e0.png'},
    {'name': 'Onion', 'image': 'https://image2url.com/r2/default/images/1773242259874-05202ca9-5396-436e-85e9-aa562a6b9fa6.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: 'product_image_${widget.product.id}',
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

            Text(
              widget.product.description,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textLight,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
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
            const SizedBox(height: 30),

            // Toppings Section
            const Text('Toppings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: toppings.length,
                itemBuilder: (context, index) {
                  return _buildAddonCard(toppings[index]['name']!, toppings[index]['image']!);
                },
              ),
            ),
            const SizedBox(height: 24),

            // Side Options Section
            const Text('Side options', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: sideOptions.length,
                itemBuilder: (context, index) {
                  return _buildAddonCard(sideOptions[index]['name']!, sideOptions[index]['image']!);
                },
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),

      // Bottom Bar (Price & Order Now)
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ]
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total price', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(text: '\$', style: TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.bold)),
                      TextSpan(
                          text: (widget.product.price * _portion).toStringAsFixed(2),
                          style: const TextStyle(color: AppColors.textDark, fontSize: 28, fontWeight: FontWeight.bold)
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 30),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentScreen(
                        product: widget.product,
                        portion: _portion,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text('ORDER NOW', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Portion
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

  // Toppings & Sides Card Widget
  Widget _buildAddonCard(String name, String imageUrl) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),
          Container(
            height: 32,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: const BoxDecoration(
              color: AppColors.textDark,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(name, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
                const Icon(Icons.add_circle, color: AppColors.primary, size: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }
}