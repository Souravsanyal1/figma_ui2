import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class FoodItem {
  final String name;
  final String description;
  final String imageUrl;
  final double rating;

  FoodItem({
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
  });
}

final List<FoodItem> foodItems = [
  FoodItem(
    name: 'Cheeseburger',
    description: "Wendy's Burger",
    imageUrl: 'https://i.ibb.co/rVBPDp3/image-6-png.png',
    rating: 4.9,
  ),
  FoodItem(
    name: 'Hamburger',
    description: 'Veggie Burger',
    imageUrl: 'https://i.ibb.co/s9nyN2b2/image-5-png.png',
    rating: 4.8,
  ),
  FoodItem(
    name: 'Hamburger',
    description: 'Chicken Burger',
    imageUrl: 'https://i.ibb.co/ch1bwRhL/image-4-png.png',
    rating: 4.6,
  ),
  FoodItem(
    name: 'Hamburger',
    description: 'Fried Chicken Burger',
    imageUrl: 'https://i.ibb.co/nNDCcX5j/image-3-png.png',
    rating: 4.5,
  ),
  FoodItem(
    name: 'Chicken Burger',
    description: 'Fried Chicken Burger',
    imageUrl: 'https://i.ibb.co/nNDCcX5j/image-3-png.png',
    rating: 4.5,
  ),
  FoodItem(
    name: 'Rost Chicken Burger',
    description: 'Fried Chicken Burger',
    imageUrl: 'https://i.ibb.co/nNDCcX5j/image-3-png.png',
    rating: 4.5,
  ),
  FoodItem(
    name: 'Pizza',
    description: 'Fried Chicken Burger',
    imageUrl: 'https://i.ibb.co/nNDCcX5j/image-3-png.png',
    rating: 4.5,
  ),
  FoodItem(
    name: 'Pizza',
    description: 'Fried Chicken Burger',
    imageUrl: 'https://i.ibb.co/nNDCcX5j/image-3-png.png',
    rating: 4.5,
  ),
  FoodItem(
    name: 'Pizza',
    description: 'Fried Chicken Burger',
    imageUrl: 'https://i.ibb.co/nNDCcX5j/image-3-png.png',
    rating: 4.5,
  ),
];

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});
  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  int _selectedIndex = 0;
  int _selectedCategoryIndex = 0;
  final List<String> categories = [
    'All',
    'Pizza',
    'Burger',
    'Drinks',
    'Dessert',
    'Healthy',
    'Noodles',
  ];

  final List<Widget> _widgetOptions = <Widget>[
    GridView.builder(
      padding: const EdgeInsets.all(20.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 columns
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.75, // Adjust this ratio to fit items perfectly
      ),
      itemCount: foodItems.length,
      itemBuilder: (context, index) {
        final item = foodItems[index];
        return FoodCard(
          name: item.name,
          description: item.description,
          imageUrl: item.imageUrl,
          rating: item.rating,
        );
      },
    ),

    // --- OTHER SCREEN PLACEHOLDERS (Unchanged) ---
    const Center(
      child: Text(
        'Profile Screen',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
    const Center(
      child: Text(
        'Add Post Screen',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
    const Center(
      child: Text(
        'Messages/Chat',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
    const Center(
      child: Text(
        'Favorites/Wishlist',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onCategorySelected(int index) {
    setState(() {
      _selectedCategoryIndex = index;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected category: ${categories[index]}'),
        duration: const Duration(milliseconds: 500),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 48,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategoryIndex == index;

          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(
                category,
                style: GoogleFonts.poppins(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              selected: isSelected,
              selectedColor: Color(0xFFEF2A39), // Primary Red
              backgroundColor: Color(0xFFFFFFFF), // Changed from grey[200]
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
                side: BorderSide(
                  color: isSelected
                      ? const Color(0xFFEF2A39)
                      : Color(0xFFFFFFFF)!,
                  width: 1.0, // Always show a thin border
                ),
              ),
              onSelected: (bool selected) {
                if (selected) {
                  _onCategorySelected(index);
                }
              },
              pressElevation: 0,
              elevation: 0, // Removed shadow for a flatter look
              shadowColor: Colors.black12,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0, // Removed shadow for a cleaner look
        backgroundColor: Color(0xFFFFFFFF), // Match scaffold bg
        toolbarHeight: 80,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Food',
                  style: GoogleFonts.lobster(
                    fontSize: 45,
                    fontWeight: FontWeight.w700,
                    color: Colors.red,
                  ),
                ),
                Text(
                  'Go',
                  style: GoogleFonts.lobster(
                    fontSize: 45,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              'Order your favourite food!',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF6A6A6A),
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Stack(
              children: [
                InkWell(
                  onTap: () {
                    // Navigate to profile or show snackbar
                    _onItemTapped(1); // Go to profile screen
                  },
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Colors.redAccent,
                          Colors.white.withOpacity(0.7),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.black45,
                      // ---------------------------------------------------
                      // 3. ASSET FIX: Replaced Image.asset with NetworkImage
                      // ---------------------------------------------------
                      backgroundImage: AssetImage(
                        'assets/images/Mask group.png',
                      ),
                      onBackgroundImageError: (exception, stackTrace) {},
                      child: ClipOval(
                        child:
                            Container(), // Empty container, as bg image is set
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 12,
                      minHeight: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2), // Softer shadow
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFF3C2F2F),
                        ),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 20.0,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('This is filter for Food'),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    height: 60,
                    width: 60,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF2A39),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    // ---------------------------------------------------
                    // 4. ASSET FIX: Replaced Image.asset with an Icon
                    // ---------------------------------------------------
                    child: const Center(
                      child: Icon(
                        FontAwesomeIcons.sliders,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          _buildCategoryChips(), // Your category chips
          const SizedBox(height: 16),
          // This Expanded will hold the scrolling content from _widgetOptions
          Expanded(child: _widgetOptions.elementAt(_selectedIndex)),
        ],
      ),
      // body end................................................................................................................................

      // bottom navigation bar started........................................................................................................
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFEF2A39),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withOpacity(0.7),
        showUnselectedLabels: true,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        iconSize: 28,
        selectedIconTheme: const IconThemeData(size: 30),
        unselectedIconTheme: const IconThemeData(size: 22),
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            label: 'Home',
            icon: const FaIcon(FontAwesomeIcons.house),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FaIcon(FontAwesomeIcons.house),
                const SizedBox(height: 4),
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
          BottomNavigationBarItem(
            label: 'Profile',
            icon: const Icon(Icons.person),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person),
                const SizedBox(height: 4),
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
          BottomNavigationBarItem(
            label: 'Add',
            icon: const FaIcon(FontAwesomeIcons.plus),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FaIcon(FontAwesomeIcons.plus),
                const SizedBox(height: 4),
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
          BottomNavigationBarItem(
            label: 'Message',
            icon: const FaIcon(FontAwesomeIcons.comment),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FaIcon(FontAwesomeIcons.comment),
                const SizedBox(height: 4),
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
          BottomNavigationBarItem(
            label: 'Favorite',
            icon: const FaIcon(FontAwesomeIcons.heart),
            activeIcon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FaIcon(FontAwesomeIcons.heart),
                const SizedBox(height: 4),
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      // bottom navigation bar end........................................................................................................
    );
  }
}

class FoodCard extends StatelessWidget {
  final String name;
  final String description;
  final String imageUrl;
  final double rating;

  const FoodCard({
    Key? key,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Image
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  // Show loading and error placeholders
                  loadingBuilder: (context, child, progress) {
                    return progress == null
                        ? child
                        : const Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.fastfood,
                        color: Colors.grey[300],
                        size: 50,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Text Content
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow[700], size: 20),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.favorite_border,
                      color: Colors.grey[400],
                      size: 24,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
