import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'home_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Product product;
  final int portion;

  const PaymentScreen({
    super.key,
    required this.product,
    required this.portion,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedPaymentMethod = 0;
  bool _saveCardDetails = true;

  @override
  Widget build(BuildContext context) {
    // Calculations
    double orderAmount = widget.product.price * widget.portion;
    double taxes = 0.30;
    double deliveryFee = 1.50;
    double totalAmount = orderAmount + taxes + deliveryFee;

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
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Order Summary Section ---
            const Text(
              'Order summary',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 20),
            _buildSummaryRow('Order', '\$${orderAmount.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            _buildSummaryRow('Taxes', '\$${taxes.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            _buildSummaryRow('Delivery fees', '\$${deliveryFee.toStringAsFixed(2)}'),
            const SizedBox(height: 16),
            const Divider(color: Colors.black12, thickness: 1),
            const SizedBox(height: 16),
            _buildSummaryRow('Total:', '\$${totalAmount.toStringAsFixed(2)}', isTotal: true),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Estimated delivery time:', style: TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w600)),
                Text('15 - 30mins', style: TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 40),

            // --- Payment Methods Section ---
            const Text(
              'Payment methods',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark),
            ),
            const SizedBox(height: 20),

            // Credit Card Option
            _buildPaymentOption(
              index: 0,
              title: 'Credit card',
              subtitle: '5105 **** **** 0505',
              iconUrl: 'https://cdn-icons-png.flaticon.com/512/196/196561.png',
            ),
            const SizedBox(height: 16),

            // Debit Card Option
            _buildPaymentOption(
              index: 1,
              title: 'Debit card',
              subtitle: '3566 **** **** 0505',
              iconUrl: 'https://cdn-icons-png.flaticon.com/512/196/196578.png',
            ),
            const SizedBox(height: 24),

            // Save Card Checkbox
            Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => _saveCardDetails = !_saveCardDetails),
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: _saveCardDetails ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: _saveCardDetails ? AppColors.primary : Colors.grey.shade400, width: 2),
                    ),
                    child: _saveCardDetails ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Save card details for future payments',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),

      // --- Bottom Pay Now Button ---
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(color: Colors.white),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total price', style: TextStyle(fontSize: 14, color: Colors.grey)),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(text: '\$', style: TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.bold)),
                      TextSpan(
                        text: totalAmount.toStringAsFixed(2),
                        style: const TextStyle(color: AppColors.textDark, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(width: 30),
            Expanded(
              child: ElevatedButton(
                onPressed: () => _showSuccessPopup(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text('Pay Now', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Summary Row Widget
  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.textDark : Colors.grey.shade600,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.textDark : Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  // Payment Option Card Widget
  Widget _buildPaymentOption({required int index, required String title, required String subtitle, required String iconUrl}) {
    bool isSelected = _selectedPaymentMethod == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedPaymentMethod = index),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.textDark : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))]
              : [],
        ),
        child: Row(
          children: [
            Image.network(iconUrl, width: 40, height: 40),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppColors.textDark)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: isSelected ? Colors.grey.shade400 : Colors.grey.shade600)),
                ],
              ),
            ),
            // Custom Radio Button
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: isSelected ? Colors.white : Colors.grey.shade300, width: 2),
              ),
              child: isSelected
                  ? Center(child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)))
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  // Success Dialog Popup
  void _showSuccessPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(Icons.check, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 24),
                const Text('Success !', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
                const SizedBox(height: 12),
                Text(
                  'Your payment was successful.\nA receipt for this purchase has\nbeen sent to your email.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.5),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: const Text('Go Back', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}