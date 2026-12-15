import 'package:flutter/material.dart';

import '../models/drink.dart';
import '../theme/app_theme.dart';
import '../widgets/drink_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final Set<String> _favorites = <String>{};
  final Map<String, int> _cart = <String, int>{};

  String _selectedCategory = 'All';
  String _query = '';
  int _selectedTab = 0;

  static const List<String> _categories = ['All', 'Coffee', 'Tea', 'Cold'];

  int get _cartCount => _cart.values.fold(0, (sum, count) => sum + count);

  List<Drink> get _visibleDrinks {
    Iterable<Drink> result = sampleDrinks;

    if (_selectedTab == 1) {
      result = result.where((drink) => _favorites.contains(drink.id));
    } else if (_selectedTab == 2) {
      result = result.where((drink) => (_cart[drink.id] ?? 0) > 0);
    } else {
      if (_selectedCategory != 'All') {
        result = result.where((drink) => drink.category == _selectedCategory);
      }
      if (_query.trim().isNotEmpty) {
        final search = _query.trim().toLowerCase();
        result = result.where(
          (drink) =>
              drink.name.toLowerCase().contains(search) ||
              drink.description.toLowerCase().contains(search),
        );
      }
    }

    return result.toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleFavorite(Drink drink) {
    setState(() {
      if (_favorites.contains(drink.id)) {
        _favorites.remove(drink.id);
      } else {
        _favorites.add(drink.id);
      }
    });
  }

  void _addToCart(Drink drink) {
    setState(() {
      _cart[drink.id] = (_cart[drink.id] ?? 0) + 1;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${drink.name} added to cart'),
          duration: const Duration(milliseconds: 900),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (_selectedTab) {
      1 => 'Your Favorites',
      2 => 'Your Cart',
      _ => 'Good Morning!',
    };

    final subtitle = switch (_selectedTab) {
      1 => 'Your saved coffee choices',
      2 => '$_cartCount items in your cart',
      _ => 'What would you like to order?',
    };

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(21, 12, 21, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.menu_rounded,
                          color: AppColors.text,
                          size: 27,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 43,
                        height: 43,
                        decoration: const BoxDecoration(
                          color: AppColors.lavender,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_outline_rounded,
                          color: AppColors.primaryDark,
                          size: 27,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 14,
                    ),
                  ),
                  if (_selectedTab == 0) ...[
                    const SizedBox(height: 17),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _query = value),
                      decoration: InputDecoration(
                        hintText: 'Search for drinks...',
                        hintStyle: const TextStyle(color: AppColors.muted),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.primaryDark,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(vertical: 15),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.2,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 9),
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final selected = _selectedCategory == category;
                          return ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            showCheckmark: false,
                            onSelected: (_) {
                              setState(() => _selectedCategory = category);
                            },
                            backgroundColor: const Color(0xFFF3EAF9),
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: selected ? Colors.white : AppColors.text,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                              side: BorderSide.none,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: _visibleDrinks.isEmpty
                  ? _EmptyState(selectedTab: _selectedTab)
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                      itemCount: _visibleDrinks.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 13),
                      itemBuilder: (context, index) {
                        final drink = _visibleDrinks[index];
                        return DrinkCard(
                          drink: drink,
                          isFavorite: _favorites.contains(drink.id),
                          quantity: _cart[drink.id] ?? 0,
                          onFavoriteTap: () => _toggleFavorite(drink),
                          onAddTap: () => _addToCart(drink),
                        );
                      },
                    ),
            ),
            _BottomNavigation(
              selectedIndex: _selectedTab,
              cartCount: _cartCount,
              onTap: _selectTab,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.selectedTab});

  final int selectedTab;

  @override
  Widget build(BuildContext context) {
    final message = switch (selectedTab) {
      1 => 'No favorites yet',
      2 => 'Your cart is empty',
      _ => 'No drinks found',
    };

    final subtitle = switch (selectedTab) {
      1 => 'Tap the heart on a drink to save it here.',
      2 => 'Add your favorite drink to get started.',
      _ => 'Try another search or category.',
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selectedTab == 2 ? Icons.shopping_bag_outlined : Icons.local_cafe_outlined,
              size: 58,
              color: AppColors.primary.withOpacity(0.55),
            ),
            const SizedBox(height: 14),
            Text(
              message,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({
    required this.selectedIndex,
    required this.cartCount,
    required this.onTap,
  });

  final int selectedIndex;
  final int cartCount;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(13, 9, 13, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          _NavItem(
            icon: Icons.home_rounded,
            label: 'Home',
            selected: selectedIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            icon: Icons.favorite_border_rounded,
            label: 'Favorites',
            selected: selectedIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavItem(
            icon: Icons.shopping_cart_outlined,
            label: 'Cart',
            selected: selectedIndex == 2,
            badge: cartCount,
            onTap: () => onTap(2),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge = 0,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.lavender : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    icon,
                    color: selected ? AppColors.primary : AppColors.muted,
                    size: 24,
                  ),
                  if (badge > 0)
                    Positioned(
                      right: -9,
                      top: -7,
                      child: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Color(0xFFE45D83),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$badge',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: selected ? AppColors.primaryDark : AppColors.muted,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
