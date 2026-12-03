import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hos/controler/usercontroller/checkout&cart/cart_controller.dart';
import 'package:hos/controler/usercontroller/home/homepage_controller.dart';
import 'package:hos/data/services/crud.dart';
import 'package:hos/core/class/handlingdataview.dart';
import 'package:hos/core/conistant/imageasset.dart';
import 'package:hos/veiw/wedget/Homepage/curved_items_view.dart';
import 'package:hos/veiw/wedget/Homepage/homesection.dart';
import 'package:hos/veiw/wedget/Homepage/titles.dart';
import 'package:hos/veiw/wedget/bulidfooter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomepageController controller = Get.find<HomepageController>();
    return Scaffold(
      resizeToAvoidBottomInset: true, // مهم مع الكيبورد
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => controller.getdata(),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              // نقاط توقف بسيطة: هاتف صغير / هاتف عادي / تابلت
              // final bool isSmallPhone = width < 360;
              // final bool isTablet = width >= 600;

              // مسافات متجاوبة اعتماداً على العرض
              final double horizontalPadding = (width * 0.035).clamp(
                12.0,
                32.0,
              );
              final double sectionSpacing = (width * 0.05).clamp(14.0, 26.0);

              // ارتفاع قائمة التصنيفات الأفقية: نسبة من العرض
              final double categoryHeight = (width * 0.3).clamp(92.0, 132.0);

              // عدد أعمدة الجريد: 2 للهاتف، 3 للتابلت الصغير، 4 للتابلت الكبير
              // final int gridCrossAxisCount = isTablet
              //     ? (width >= 900 ? 4 : 3)
              //     : 2;
              // final double gridSpacing = isSmallPhone ? 6.0 : 8.0;

              // عرض الكارت الفعلي بعد خصم الـ padding والمسافات
              // final double cardWidth =
              //     (width -
              //         (horizontalPadding * 2) -
              //         (gridSpacing * (gridCrossAxisCount - 1))) /
              //     gridCrossAxisCount;

              return GetBuilder<HomepageController>(
                id: 'home_data',
                builder: (_) => HandlingDataView(
                  emptyStyle: EmptyStateStyle.style2,
                  mediaType: HandlingMediaType.svgImage,
                  mode: HandlingMode.fullScreen,
                  showRetryButton: true,
                  onRetry: () {
                    controller.getdata();
                  },
                  statusrequest:
                      controller.statusrequest == Statusrequest.loading
                      ? Statusrequest.none
                      : controller.statusrequest,
                  widget: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                            vertical: sectionSpacing * 0.1,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ═════════ 1) البانر السلايدر ═════════
                              HomeBannerSlider(
                                banners: controller.banners,
                                //  HomeMock.banners
                                isArabic: controller.isarabic,
                                onTap: (banner) {
                                  if (banner.targetType == 'category' &&
                                      banner.targetId != null) {
                                    final i = controller.categories.indexWhere(
                                      (c) => '${c.id}' == '${banner.targetId}',
                                    );
                                    if (i >= 0) {
                                      controller.gotoitems(
                                        controller.categories,
                                        i,
                                        '${banner.targetId}',
                                      );
                                    }
                                  }
                                },
                              ),

                              SizedBox(height: sectionSpacing),
                              Titles(title: "Categories".tr),
                              SizedBox(height: sectionSpacing * 0.6),

                              CurvedCategoriesView(
                                categoryHeight: categoryHeight,
                              ),

                              // ═════════ 3) وصل حديثاً ═════════
                              SizedBox(height: sectionSpacing),
                              Skeletonizer(
                                enabled:
                                    controller.statusrequest ==
                                    Statusrequest.loading,
                                child: Titles(title: "New Items".tr),
                              ),
                              SizedBox(height: sectionSpacing * 0.6),
                              Skeletonizer(
                                enabled:
                                    controller.statusrequest ==
                                    Statusrequest.loading,
                                child: Homesheardcard(
                                  items: controller.newArival,
                                  isArabic: controller.isarabic,
                                  onTap: (item) {
                                    controller.gotoitemsdetails(item);
                                  },
                                ),
                              ),

                              SizedBox(height: sectionSpacing),

                              if (controller.offerItems.isNotEmpty) ...[
                                Skeletonizer(
                                  enabled:
                                      controller.statusrequest ==
                                      Statusrequest.loading,
                                  child: Titles(title: "Special Offers".tr),
                                ),
                                SizedBox(height: sectionSpacing * 0.6),

                                Skeletonizer(
                                  enabled:
                                      controller.statusrequest ==
                                      Statusrequest.loading,
                                  child: Homesheardcard(
                                    items: controller.offerItems,
                                    isArabic: controller.isarabic,
                                    onTap: (item) {
                                      controller.gotoitemsdetails(item);
                                    },
                                  ),
                                ),
                                SizedBox(height: sectionSpacing * 0.5),
                              ],
                              SizedBox(height: sectionSpacing * 0.5),
                              Skeletonizer(
                                enabled:
                                    controller.statusrequest ==
                                    Statusrequest.loading,
                                child: Titles(title: "Most Sale".tr),
                              ),
                              SizedBox(height: sectionSpacing * 0.6),
                              Skeletonizer(
                                enabled:
                                    controller.statusrequest ==
                                    Statusrequest.loading,
                                child: Homesheardcard(
                                  items: controller.mostsaleitem,
                                  isArabic: controller.isarabic,
                                  onTap: (item) {
                                    controller.gotoitemsdetails(item);
                                  },
                                ),
                              ),
                              //footer
                              SizedBox(height: sectionSpacing * 0.6),
                              Center(child: buildFooter()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class AddToCartButton extends StatelessWidget {
  final int itemId;

  AddToCartButton({super.key, required this.itemId});

  // متغير الحالة الخاص بالزر ده فقط
  final RxBool added = false.obs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Obx(() {
      final buttonColor = added.value
          ? theme.colorScheme.tertiary
          : theme.colorScheme.primary;
      final iconColor = added.value
          ? theme.colorScheme.onTertiary
          : theme.colorScheme.onPrimary;
      return InkWell(
        onTap: () {
          // 1️⃣ إضافة للـ Cart
          Get.find<CartController>().addtocart(itemId, 1);

          // 2️⃣ تغيير اللون لعلامة صح
          added.value = true;

          // 3️⃣ بعد ثانية يرجع للوضع الطبيعي
          Future.delayed(const Duration(seconds: 1), () {
            added.value = false;
          });
        },
        borderRadius: BorderRadius.circular(20),
        child: Tooltip(
          message: 'Add to cart'.tr,
          child: Semantics(
            label: 'Add to cart'.tr,
            button: true,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 48,
              width: 48,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: buttonColor,
                shape: BoxShape.circle,
              ),
              child: AnimatedSwitcher(
                switchInCurve: Curves.bounceIn,
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: added.value
                    ? Icon(
                        Icons.check,
                        key: ValueKey('check'),
                        color: iconColor,
                        size: 20,
                      )
                    : SvgPicture.asset(
                        Imageasset.cart,
                        key: const ValueKey('cart'),
                        colorFilter: ColorFilter.mode(
                          iconColor,
                          BlendMode.srcIn,
                        ),
                      ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
