import 'package:flutter/material.dart';

class PromoBannerCard extends StatelessWidget {
  final Color backgroundColor;
  final String smallTitle;
  final String mainTitle;
  final String subtitle;
  final String imageUrl;

  const PromoBannerCard({
    super.key,
    required this.backgroundColor,
    required this.smallTitle,
    required this.mainTitle,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      margin: const EdgeInsets.only(right: 16),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Promo: $mainTitle')));
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(smallTitle, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 10),
                    Text(mainTitle, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                  ],
                ),
                Positioned(
                  bottom: -10,
                  right: -10,
                  child: Image.network(imageUrl, height: 110, width: 110, fit: BoxFit.cover),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}