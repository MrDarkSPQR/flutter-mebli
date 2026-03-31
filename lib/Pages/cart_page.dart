import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Bag',
          style: TextStyle(color: Color(0xFF181725), fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                'Products',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF181725)),
              ),
              const SizedBox(height: 16),
              _buildCartItem('assets/productdano1.png', 'Arla DANO Full Cream Milk Powder Instant', '৳200', '৳182', true),
              const SizedBox(height: 16),
              _buildCartItem('assets/productnido1.png', 'Nestle Nido Full Cream Milk Powder Instant', '৳200', '৳342', false),
              const SizedBox(height: 24),
              SizedBox(
                width: 343,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8F5E9),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text(
                    'Add More Product',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6CC51D)),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Expected Date & Time',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF181725)),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F3F2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, color: Color(0xFF7C7C7C)),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text('Select Date', style: TextStyle(fontSize: 14, color: Color(0xFF7C7C7C))),
                    ),
                    Icon(Icons.keyboard_arrow_down, color: Color(0xFF7C7C7C)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildTimeSlot('8 AM - 11 AM', false),
                  _buildTimeSlot('11 AM - 12 PM', true),
                  _buildTimeSlot('12 PM - 2 PM', false),
                  _buildTimeSlot('2 PM - 4 PM', false),
                  _buildTimeSlot('4 PM - 6 PM', false),
                  _buildTimeSlot('6 PM - 8 PM', false),
                ],
              ),
              const SizedBox(height: 30),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Delivery Location',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF181725)),
                  ),
                  Text(
                    'Change',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6CC51D)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F3F2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.location_on_outlined, color: Color(0xFF7C7C7C)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Floor 4, Wakil Tower, Ta 131 Gulshan Badda Link Road',
                      style: TextStyle(fontSize: 14, color: Color(0xFF7C7C7C), height: 1.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              _buildTotalRow('Subtotal', 'BDT362'),
              const SizedBox(height: 12),
              _buildTotalRow('Delivery Charge', 'BDT50'),
              const SizedBox(height: 12),
              _buildTotalRow('Total', 'BDT412', isBold: true),
              const SizedBox(height: 30),
              const Text(
                'Payment Method',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF181725)),
              ),
              const SizedBox(height: 16),
              Container(
                width: 342,
                height: 85,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6CC51D),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.account_balance_wallet_outlined, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Tap Here to select your\nPayment Method',
                        style: TextStyle(fontSize: 14, color: Color(0xFF181725)),
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Color(0xFF181725)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6CC51D),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 0,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 24),
                Text(
                  'Place Order',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCartItem(String imagePath, String title, String oldPrice, String newPrice, bool showDiscount) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              width: 115,
              height: 121,
              decoration: BoxDecoration(
                border: Border.all(color: showDiscount ? const Color(0xFF9129FD) : Colors.transparent, width: 2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
            if (showDiscount)
              Positioned(
                top: -5,
                left: -5,
                child: Container(
                  width: 55,
                  height: 55,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF37A20),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      '20%\nOFF',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF181725)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                oldPrice,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF7C7C7C),
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    newPrice,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFF37A20)),
                  ),
                  Container(
                    width: 121,
                    height: 35,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF5E5E),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.remove, color: Colors.white, size: 20),
                        ),
                        const Text('1', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Container(
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6CC51D),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.add, color: Colors.white, size: 20),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSlot(String time, bool isSelected) {
    return Container(
      width: 103,
      height: 52,
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : const Color(0xFFF2F3F2),
        border: Border.all(color: isSelected ? const Color(0xFF6CC51D) : Colors.transparent),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          time,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xFF6CC51D) : const Color(0xFF7C7C7C),
          ),
        ),
      ),
    );
  }

  Widget _buildTotalRow(String label, String amount, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: const Color(0xFF181725),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: const Color(0xFF181725),
          ),
        ),
      ],
    );
  }
}