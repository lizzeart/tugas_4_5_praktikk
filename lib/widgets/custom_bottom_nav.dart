import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 90,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5)),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(context, Icons.home_filled, 'Home', const Color(0xFFFE4C24)),
            _buildNavItem(context, Icons.explore_outlined, 'Browse', Colors.grey),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Membuka Keranjang')));
              },
              child: Container(
                height: 60,
                width: 60,
                decoration: const BoxDecoration(
                  color: Color(0xFFFE4C24),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Color(0x40FE4C24), blurRadius: 10, offset: Offset(0, 5)),
                  ],
                ),
                child: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 28),
              ),
            ),
            _buildNavItem(context, Icons.receipt_long_outlined, 'Orders', Colors.grey),
            _buildNavItem(context, Icons.person_outline, 'Profile', Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label, Color color) {
    return InkResponse(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Navigasi ke $label')));
      },
      radius: 30,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}