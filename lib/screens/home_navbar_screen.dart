import 'package:flutter/material.dart';

class HomeNavbarScreen extends StatefulWidget {
  const HomeNavbarScreen({super.key});

  @override
  State<HomeNavbarScreen> createState() => _HomeNavbarScreenState();
}

class _HomeNavbarScreenState extends State<HomeNavbarScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  final List<Widget> _pages = [
    const Center(child: Text('Home Page')),
    const Center(child: Text('Profile Page')),
    const Center(child: Text('Updates Page')),
    const Center(child: Text('Settings Page')),
  ];

  @override
  void initState() {
    super.initState();
    _fabController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _fabAnimation = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _fabController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == 2) {
      // FAB center action tapped
      _fabController.forward().then((value) => _fabController.reverse());
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      floatingActionButton: AnimatedBuilder(
        animation: _fabAnimation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _fabAnimation.value),
            child: FloatingActionButton(
              onPressed: () => _onItemTapped(2),
              backgroundColor: Colors.grey[800],
              elevation: 4,
              child: const Icon(Icons.add, size: 28),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Colors.white,
        elevation: 10,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildNavItem(Icons.home, 0),
                  _buildNavItem(Icons.person, 1),
                ],
              ),
              Row(
                children: [
                  _buildNavItem(Icons.update, 3),
                  _buildNavItem(Icons.settings, 4), // Optional extra
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return MaterialButton(
      minWidth: 50,
      onPressed: () => _onItemTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: isSelected ? Colors.grey[800] : Colors.grey[400]),
          const SizedBox(height: 2),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 3,
            width: isSelected ? 20 : 0,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(2),
            ),
          )
        ],
      ),
    );
  }
}
