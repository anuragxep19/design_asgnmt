import 'package:design/search.dart';
import 'package:design/widgets/shop_icon.dart';
import 'package:flutter/material.dart';

class NavigationMenu extends StatefulWidget {
  const NavigationMenu({super.key});

  @override
  State<NavigationMenu> createState() => _NavigationMenuState();
}

class _NavigationMenuState extends State<NavigationMenu> {
  final PageController _pageController = PageController();

  int _selectedIndex = 1;

  final List<Widget> _screens = [Search()];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(controller: _pageController, children: _screens),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
        onTap: _onItemTapped,

        items: [
          _buildItem(Icons.home_filled, "Home", 0),
          _buildItem(Icons.search, "Search", 1),
          _buildItem(null, "Bag", 2),
          _buildItem(Icons.person, "Profile", 3),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildItem(IconData? icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;

    return BottomNavigationBarItem(
      label: label,
      icon: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),

        child: icon != null
            ? Icon(
                icon,
                color: isSelected ? Colors.pinkAccent : Colors.grey,
                size: 30,
              )
            : ShopIcon2(isSelected: isSelected),
      ),
    );
  }
}
