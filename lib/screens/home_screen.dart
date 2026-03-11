import 'package:flutter/material.dart';
import '../widgets/category_item.dart';
import '../widgets/promo_banner_card.dart';
import '../widgets/restaurant_card.dart';
import '../widgets/custom_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(context),
                _buildPromoSection(),
                _buildSectionHeader(context, 'Categories', 'See All'),
                _buildCategoriesSection(),
                _buildSectionHeader(context, 'Popular Near You', 'See All'),
                _buildPopularRestaurantsSection(),
                _buildSectionHeader(context, 'Featured Restaurants', 'See All'), 
                _buildDemoBuilderSection(),
                const SizedBox(height: 120), // Ruang ekstra agar list tidak tertutup bottom nav
              ],
            ),
          ),
          const CustomBottomNav(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFFFE4C24)),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('DELIVER TO', style: TextStyle(fontSize: 10, color: Color(0xFFFE4C24), fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Text('San Francisco, CA', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey.shade600),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_none, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Membuka pencarian...')));
      },
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 5)),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 12),
            const Expanded(
              child: IgnorePointer(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for dishes or restaurants',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              ),
            ),
            const Icon(Icons.tune, color: Color(0xFFFE4C24)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
          InkWell(
            onTap: () {
               ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Lihat semua $title')));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Text(subtitle, style: const TextStyle(fontSize: 14, color: Color(0xFFFE4C24), fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  // 1. ListView (Default)
  Widget _buildPromoSection() {
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          PromoBannerCard(
            backgroundColor: Color(0xFFFE4C24),
            smallTitle: 'Special Offer',
            mainTitle: 'Get 50% OFF\nyour first order',
            subtitle: 'Valid for new users only',
            imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=200&q=80', // Gambar Salad/Burger
          ),
          PromoBannerCard(
            backgroundColor: Color(0xFF1CB14F),
            smallTitle: 'Free Delivery',
            mainTitle: 'Healthy food\nat your door',
            subtitle: 'On orders over \$20',
            imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=200&q=80', // Gambar Salad
          ),
        ],
      ),
    );
  }

  // 2. ListView.custom
  Widget _buildCategoriesSection() {
    final categories = [
      {'title': 'Pizza', 'img': 'https://cdn-icons-png.flaticon.com/512/3132/3132693.png', 'color': const Color(0xFFFEF4E6)},
      {'title': 'Sushi', 'img': 'https://cdn-icons-png.flaticon.com/512/3173/3173322.png', 'color': const Color(0xFFE6F7ED)},
      {'title': 'Burgers', 'img': 'https://cdn-icons-png.flaticon.com/512/3075/3075977.png', 'color': const Color(0xFFFEFBF0)},
      {'title': 'Mexican', 'img': 'https://cdn-icons-png.flaticon.com/512/4825/4825292.png', 'color': const Color(0xFFFFEEEE)},
      {'title': 'Desserts', 'img': 'https://cdn-icons-png.flaticon.com/512/992/992750.png', 'color': const Color(0xFFFBFBFB)},
    ];

    return SizedBox(
      height: 110,
      child: ListView.custom(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        childrenDelegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            final category = categories[index];
            return CategoryItem(
              title: category['title'] as String,
              imageUrl: category['img'] as String,
              backgroundColor: category['color'] as Color,
            );
          },
          childCount: categories.length,
        ),
      ),
    );
  }

  // 3. ListView.separated
  Widget _buildPopularRestaurantsSection() {
    final restaurants = [
      {'id': 1, 'img': 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
       'name': 'The Golden Skillet', 'cuisine': 'American • Burgers • Grill', 'rating': 4.8, 'time': '20–30 min', 
       'fee': 0.0, 'price': '\$\$', 'promoted': true},
      {'id': 2, 'img': 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?auto=format&fit=crop&w=600&q=80', 
      'name': 'Mizumi Sushi Bar', 'cuisine': 'Japanese • Sushi • Ramen', 'rating': 4.5, 'time': '35–45 min', 
      'fee': 2.99, 'price': '\$\$\$', 'promoted': false},
    ];

    return ListView.separated(
      shrinkWrap: true, 
      physics: const NeverScrollableScrollPhysics(), 
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: restaurants.length,
      separatorBuilder: (context, index) => const SizedBox(height: 20),
      itemBuilder: (context, index) {
        final resto = restaurants[index];
        return RestaurantCard(
          imageUrl: resto['img'] as String,
          name: resto['name'] as String,
          cuisine: resto['cuisine'] as String,
          rating: resto['rating'] as double,
          deliveryTime: resto['time'] as String,
          deliveryFee: resto['fee'] as double,
          priceRange: resto['price'] as String,
          isPromoted: resto['promoted'] as bool,
        );
      },
    );
  }

  // 4. ListView.builder
  Widget _buildDemoBuilderSection() {
    final demoRestos = [
      {'name': 'Spicy Wok', 'cuisine': 'Asian', 'rating': 4.9, 
      'img': 'https://images.unsplash.com/photo-1563379926898-05f4575a45d8?auto=format&fit=crop&w=150&q=80'},
      {'name': 'Taco Fiesta', 'cuisine': 'Mexican', 'rating': 4.6, 
      'img': 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=150&q=80'},
      {'name': 'Pasta House', 'cuisine': 'Italian', 'rating': 4.7, 
      'img': 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?auto=format&fit=crop&w=150&q=80'},
    ];

    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: demoRestos.length,
        itemBuilder: (context, index) {
          final resto = demoRestos[index];
          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade200),
            ),
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(resto['img'] as String, width: 60, 
                  height: 60, fit: BoxFit.cover),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(resto['name'] as String, style: const TextStyle(fontSize: 14, 
                      fontWeight: FontWeight.bold, color: Colors.black87), maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(resto['cuisine'] as String, style: TextStyle(fontSize: 12, 
                      color: Colors.grey.shade600), maxLines: 1, 
                      overflow: TextOverflow.ellipsis),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}