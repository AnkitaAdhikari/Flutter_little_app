import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ---------------- LOGOUT FUNCTION ----------------
  void logout(BuildContext context) async {
    await AuthService.logout();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: const Text(
          "ShopNexus",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          const Icon(Icons.favorite_border, color: Colors.black),
          const SizedBox(width: 10),

          // CART ICON
          Stack(
            children: const [
              Icon(Icons.shopping_cart, color: Colors.black),
              Positioned(
                right: 0,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text(
                    "3",
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 10),

          // ---------------- LOGOUT BUTTON ----------------
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: () => logout(context),
          ),

          const SizedBox(width: 10),
        ],
      ),

      // ---------------- BODY ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // SEARCH BAR
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search for products, brands and more",
                    icon: Icon(Icons.search),
                    suffixIcon: Icon(Icons.camera_alt),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // BANNER
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: const LinearGradient(
                    colors: [Colors.orange, Colors.yellow],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text("NEW COLLECTION"),
                            SizedBox(height: 10),
                            Text(
                              "SUMMER SALE 50-80% OFF",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: null,
                              child: Text("SHOP NOW"),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.shopping_bag, size: 60),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // CATEGORIES
              const Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryItem(name: "Men", icon: Icons.person),
                    CategoryItem(name: "Women", icon: Icons.person_2),
                    CategoryItem(name: "Electronics", icon: Icons.headphones),
                    CategoryItem(name: "Shoes", icon: Icons.shopping_bag),
                    CategoryItem(name: "Bags", icon: Icons.work),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // BEST SELLING
              const Text(
                "Best Selling",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ProductCard(
                      name: "Nike Air Max",
                      price: "₹4,999",
                      rating: "4.5",
                    ),
                    ProductCard(
                      name: "boAt Headphones",
                      price: "₹1,499",
                      rating: "4.3",
                    ),
                    ProductCard(
                      name: "Fossil Watch",
                      price: "₹6,495",
                      rating: "4.6",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // ---------------- BOTTOM NAV ----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Wishlist"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// ---------------- CATEGORY WIDGET ----------------
class CategoryItem extends StatelessWidget {
  final String name;
  final IconData icon;

  const CategoryItem({
    super.key,
    required this.name,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            child: Icon(icon),
          ),
          const SizedBox(height: 5),
          Text(name),
        ],
      ),
    );
  }
}

// ---------------- PRODUCT CARD ----------------
class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String rating;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[100],
      ),
      child: Column(
        children: [
          const Icon(Icons.image, size: 80),
          const SizedBox(height: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(price),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.orange, size: 16),
              Text(rating),
            ],
          ),
        ],
      ),
    );
  }
}