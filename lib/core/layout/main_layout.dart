import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../constants/app_constants.dart';

class MainLayout extends StatefulWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<NavigationItem> _navItems = [
    NavigationItem(
      icon: LucideIcons.home,
      label: 'Accueil',
      route: '/home',
    ),
    NavigationItem(
      icon: LucideIcons.users,
      label: 'Communautés',
      route: '/communities',
    ),
    NavigationItem(
      icon: LucideIcons.activity, // Pulse icon
      label: 'Pulse',
      route: '/pulse',
    ),
    NavigationItem(
      icon: LucideIcons.calendar,
      label: 'Événements',
      route: '/events',
    ),
    NavigationItem(
      icon: LucideIcons.user,
      label: 'Profil',
      route: '/profile',
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    context.go(_navItems[index].route);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Update selected index based on current route
    final currentRoute = GoRouterState.of(context).uri.path;
    final index =
        _navItems.indexWhere((item) => item.route.startsWith(currentRoute));
    if (index != -1 && index != _selectedIndex) {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        height: 72,
        decoration: BoxDecoration(
          color: isDark ? AppColors.primaryDark : AppColors.surfaceLight,
          border: Border(
            top: BorderSide(
              color: AppColors.amberSignature.withOpacity(0.2),
              width: 1,
            ),
          ),
          boxShadow: AppShadows.level2(isDark),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_navItems.length, (index) {
            final item = _navItems[index];
            final isSelected = _selectedIndex == index;

            return Expanded(
              child: InkWell(
                onTap: () => _onItemTapped(index),
                child: AnimatedContainer(
                  duration: AppDurations.normal,
                  curve: AppCurves.standard,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Active indicator
                      AnimatedContainer(
                        duration: AppDurations.normal,
                        curve: AppCurves.emphasized,
                        height: 3,
                        width: isSelected ? 32 : 0,
                        decoration: BoxDecoration(
                          color: colorScheme.primary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      // Icon with badge
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          AnimatedScale(
                            duration: AppDurations.fast,
                            scale: isSelected ? 1.1 : 1.0,
                            child: Icon(
                              item.icon,
                              size: isSelected ? 26 : 24,
                              color: isSelected
                                  ? colorScheme.primary
                                  : (isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight),
                            ),
                          ),
                          if (item.badge != null && item.badge! > 0)
                            Positioned(
                              right: -8,
                              top: -4,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 18,
                                  minHeight: 18,
                                ),
                                child: Text(
                                  item.badge! > 9 ? '9+' : '${item.badge}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Label
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected
                              ? colorScheme.primary
                              : (isDark
                                  ? AppColors.textSecondaryDark
                                  : AppColors.textSecondaryLight),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class NavigationItem {
  final IconData icon;
  final String label;
  final String route;
  final int? badge;

  NavigationItem({
    required this.icon,
    required this.label,
    required this.route,
    this.badge,
  });
}
