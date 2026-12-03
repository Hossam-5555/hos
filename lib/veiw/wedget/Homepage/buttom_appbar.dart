import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hos/core/conistant/app_colors.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

// ─────────────────────────────────────────
// موديل الـ Tab
// ─────────────────────────────────────────
class NavItem {
  final String label;
  final String? svgAsset; // لو الأيقونة SVG
  final String? imageAsset; // لو الأيقونة Image عادية
  final IconData? icon; // لو الأيقونة Material Icon

  const NavItem({
    required this.label,
    this.svgAsset,
    this.imageAsset,
    this.icon,
  });
}

// ─────────────────────────────────────────
// الـ Widget المستقل
// ─────────────────────────────────────────
class CustomBottomNavBar extends StatelessWidget {
  final List items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool visible;
  final int cartcount;
  final bool? isbadgeActive;
  const CustomBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.visible = true,
    this.cartcount = 0,
    this.isbadgeActive,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.of(context).size.width;

    return AnimatedSlide(
      offset: visible ? Offset.zero : const Offset(0, 2),
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeInQuad,
      child: IgnorePointer(
        ignoring: !visible,
        child: LiquidGlassLayer(
          settings: LiquidGlassSettings(
            glassColor: AppColors.white.withAlpha(50),
          ),
          child: LiquidGlass(
            shape: LiquidRoundedSuperellipse(borderRadius: 40),
            child: Container(
              padding: EdgeInsets.all(6),
              width: width * 0.9,
              height: 65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
              ),
              child: Row(
                children: List.generate(items.length, (index) {
                  final isSelected = currentIndex == index;
                  final item = items[index];

                  return Expanded(
                    child: Semantics(
                      label: item.label,
                      button: true,
                      selected: isSelected,
                      child: GestureDetector(
                        onTap: () => onTap(index),
                        child: AnimatedContainer(
                          // margin: const EdgeInsets.symmetric(horizontal: 5),
                          duration: const Duration(milliseconds: 100),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.buttoncolor : null,
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // ── الأيقونة ──
                              Badge(
                                isLabelVisible: index == 2,
                                label: Text("$cartcount"),
                                child: _buildIcon(item, isSelected, isDark),
                              ),
                              const SizedBox(height: 2),
                              // ── النص ──
                              Text(
                                item.label,
                                style: TextStyle(
                                  fontSize: isSelected ? 12 : 10,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w200,
                                  color: isSelected
                                      ? Colors.white
                                      : isDark
                                      ? Colors.grey.shade400
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(NavItem item, bool isSelected, bool isDark) {
    final size = isSelected ? 25.0 : 22.0;

    // Image Asset
    if (item.imageAsset != null) {
      return ClipOval(
        child: SizedBox(
          height: size,
          width: size,
          child: Image.asset(item.imageAsset!, fit: BoxFit.contain),
        ),
      );
    }

    // SVG Asset
    if (item.svgAsset != null) {
      return SvgPicture.asset(
        item.svgAsset!,
        height: size,
        width: size,
        colorFilter: ColorFilter.mode(
          isSelected
              ? Colors.white
              : isDark
              ? Colors.grey.shade400
              : Colors.black,
          BlendMode.srcIn,
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
