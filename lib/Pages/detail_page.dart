import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          'Product Details',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Center(
                      child: Container(
                        width: 294,
                        height: 308,
                        color: const Color(0xFFF2F3F2),
                        child: Image.asset(
                          'assets/productdano1.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          width: 66,
                          height: 66,
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFF6CC51D)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.asset('assets/productdano1.png', fit: BoxFit.contain),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 66,
                          height: 66,
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFF2F3F2)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.asset('assets/productdano2.png', fit: BoxFit.contain),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const SizedBox(
                      width: 343,
                      height: 60,
                      child: Text(
                        'Arla DANO Full Cream Milk Powder Instant',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF181725),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // ВИПРАВЛЕНИЙ БЛОК: прибрано жорсткі розміри SizedBox для тексту
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '1 KG',
                          style: TextStyle(
                            fontSize: 29,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF181725),
                          ),
                        ),
                        Text(
                          '৳182',
                          style: TextStyle(
                            fontSize: 29,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6CC51D),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    const Row(
                      children: [
                        Icon(Icons.format_list_bulleted, color: Color(0xFF7C7C7C)),
                        SizedBox(width: 8),
                        Text(
                          'Dairy Products',
                          style: TextStyle(fontSize: 16, color: Color(0xFF181725)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.notes, color: Color(0xFF7C7C7C)),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Et quidem faciunt, ut summum bonum sit extremum et rationibus conquisitis de voluptate. Sed ut summum bonum sit id,',
                            style: TextStyle(fontSize: 16, color: Color(0xFF7C7C7C), height: 1.5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'You can also check this items',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF181725)),
                    ),
                    const SizedBox(height: 16),
                    _buildCrossSellItem('assets/productnido1.png', 'Nestle Nido Full Cream Milk Powder Instant', '৳342', '৳270'),
                    const SizedBox(height: 12),
                    _buildCrossSellItem('assets/productdano1.png', 'Arla DANO Full Cream Milk Powder Instant', '৳342', '৳270'),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: 343,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6CC51D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Add to Bag',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.shopping_bag_outlined, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCrossSellItem(String imagePath, String title, String oldPrice, String newPrice) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            width: 115,
            height: 121,
            color: Colors.white,
            child: Image.asset(imagePath, fit: BoxFit.contain),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF181725)),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  oldPrice,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF7C7C7C),
                    fontFamily: 'Poppins',
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                Text(
                  newPrice,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF37A20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}