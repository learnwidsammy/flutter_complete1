import 'package:flutter/material.dart';
import 'package:flutter_complete/themedata.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = List.generate(
      _navIcons.length,
      (index) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Center(
          key: ValueKey<int>(index),
          child: Text(
            _getPageTitle(index),
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  String _getPageTitle(int index) {
    switch (index) {
      case 0:
        return 'Home Page';
      case 1:
        return 'Profile Page';
      case 2:
        return 'Favorites Page';
      case 3:
        return 'Notifications Page';
      default:
        return '';
    }
  }

  final List<IconData> _navIcons = [
    Icons.home_rounded,
    Icons.person_rounded,
    Icons.favorite_rounded,
    Icons.notifications_rounded,
  ];

  static const double _navBarHeight = 65.0;
  static const double _selectorSize = 50.0;
  static const double _iconSize = 28.0;
  final Color _selectorColor = Colors.pink;
  Color get _navBarColor => Theme.of(context).colorScheme.surface;

  // --- This function handles icon taps to change the page ---
  void _onIconTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final navBarWidth = (screenWidth * 0.85).clamp(280.0, 500.0);
    final itemWidth = navBarWidth / _navIcons.length;
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text("Super Learning Academy"),
        actions: <Widget>[
          PopupMenuButton<String>(
            onSelected: (String result) {
              if (result == 'toggle_mode') {
                themeProvider.toggleTheme();
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'toggle_mode',
                child: Consumer<ThemeProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Day/Night Mode'),
                        Icon(
                          provider.isDarkMode
                              ? Icons.nightlight_round
                              : Icons.wb_sunny,
                          size: 22,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ],
                    );
                  },
                ),
              ),
              const PopupMenuItem<String>(
                value: 'settings',
                child: Text('Settings'),
              ),
              const PopupMenuItem<String>(value: 'help', child: Text('Help')),
            ],
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          // Use IndexedStack to keep all pages alive and prevent flicker
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            child: IndexedStack(
              key: ValueKey<int>(_selectedIndex),
              index: _selectedIndex,
              children: _pages,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
              height: _navBarHeight,
              width: navBarWidth,
              decoration: BoxDecoration(
                color: _navBarColor,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(150),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Static selector (no animation)
                  Positioned(
                    left:
                        (_selectedIndex * itemWidth) +
                        (itemWidth - _selectorSize) / 2,
                    child: Container(
                      width: _selectorSize,
                      height: _selectorSize,
                      decoration: BoxDecoration(
                        color: _selectorColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(_navIcons.length, (index) {
                      final icon = _navIcons[index];
                      final isSelected = _selectedIndex == index;
                      return Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _onIconTapped(index),
                          child: Icon(
                            icon,
                            size: _iconSize,
                            color: isSelected ? Colors.white : Colors.grey[500],
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- This Drawer is the same as your previous code ---
  Drawer _buildDrawer() {
    final theme = Theme.of(context);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primary),
            child: Center(
              child: Text(
                'Super Learning Academy',
                style:
                    theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ) ??
                    const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: theme.iconTheme.color),
            title: Text('Home', style: theme.textTheme.bodyLarge),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: Icon(Icons.person, color: theme.iconTheme.color),
            title: Text('Profile', style: theme.textTheme.bodyLarge),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
