import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Grocery Plus',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  Icon(Icons.notifications_none, color: Color(0xFF333333)),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 342,
                height: 45,
                child: Row(
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6CC51D),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.location_on, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Your Location',
                            style: TextStyle(fontSize: 11, color: Color(0xFF7C7C7C)),
                          ),
                          Text(
                            '32 Llanberis Close, Tonteg, CF38 1HR',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF333333)),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Color(0xFF333333)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: 343,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F3F2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Row(
                  children: [
                    SizedBox(width: 16),
                    Icon(Icons.search, color: Color(0xFF7C7C7C)),
                    SizedBox(width: 10),
                    Text(
                      'Search Anything',
                      style: TextStyle(fontSize: 14, color: Color(0xFF7C7C7C)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCategoryCard(context, 'assets/item1.png', 'Fruits & Vegetables', 66, 110),
                      _buildCategoryCard(context, 'assets/item2.png', 'Breakfast', 113, 117),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCategoryCard(context, 'assets/item3.png', 'Beverages', 80, 114),
                      _buildCategoryCard(context, 'assets/item4.png', 'Meat & Fish', 137, 101),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCategoryCard(context, 'assets/item5.png', 'Snacks', 90, 94),
                      _buildCategoryCard(context, 'assets/item6.png', 'Dairy', 149, 137, isClickable: true),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String imagePath, String title, double imgWidth, double imgHeight, {bool isClickable = false}) {
    return GestureDetector(
      onTap: isClickable ? () {
        Navigator.pushNamed(context, '/detail'); 
      } : null,
      child: Container(
        width: 165,
        height: 160,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 117,
              child: Center(
                child: Image.asset(
                  imagePath,
                  width: imgWidth,
                  height: imgHeight,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF181725),
              ),
            ),
          ],
        ),
      ),
    );
  }
}