import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/app_dimens.dart';
import '../../widgets/pillar_scaffold.dart';

class _Product {
  final String name;
  final String unit;
  final double price;
  final String image;
  const _Product(this.name, this.unit, this.price, this.image);
}

const _accent = AppColors.pillarGrocery;

const List<_Product> _catalog = [
  _Product('Maize Meal', '10kg', 89.99, 'assets/images/groceries/maize.png'),
  _Product('Brown Bread', 'loaf', 16.50, 'assets/images/groceries/bread.png'),
  _Product('Fresh Milk', '2L', 32.99, 'assets/images/groceries/milk.png'),
  _Product('Eggs', '30s tray', 84.99, 'assets/images/groceries/eggs.png'),
  _Product('Sugar', '2.5kg', 54.99, 'assets/images/groceries/sugar.png'),
  _Product('Cooking Oil', '2L', 69.99, 'assets/images/groceries/oil.png'),
  _Product('Rice', '5kg', 79.99, 'assets/images/groceries/rice.png'),
  _Product('Tomatoes', '1kg', 24.99, 'assets/images/groceries/tomatoes.png'),
];

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key});

  @override
  State<GroceryScreen> createState() => _GroceryScreenState();
}

class _GroceryScreenState extends State<GroceryScreen> {
  final Map<String, int> _cart = {}; // product name -> qty

  int get _itemCount => _cart.values.fold(0, (a, b) => a + b);
  double get _total {
    double t = 0;
    for (final p in _catalog) {
      t += (_cart[p.name] ?? 0) * p.price;
    }
    return t;
  }

  void _add(_Product p) {
    setState(() => _cart[p.name] = (_cart[p.name] ?? 0) + 1);
    AppState.instance.track('Grocery Store', 'Added ${p.name} to cart',
        detail: 'R${p.price.toStringAsFixed(2)} · ${p.unit}');
  }

  void _remove(_Product p) {
    setState(() {
      final q = (_cart[p.name] ?? 0) - 1;
      if (q <= 0) {
        _cart.remove(p.name);
      } else {
        _cart[p.name] = q;
      }
    });
  }

  void _checkout() {
    final count = _itemCount;
    final total = _total;
    AppState.instance.track('Grocery Store', 'Placed grocery order',
        detail: '$count items · R${total.toStringAsFixed(2)}');
    setState(_cart.clear);
    showAppliedSheet(
      context,
      accent: _accent,
      title: 'Order placed',
      message:
          'Your order of $count items (R${total.toStringAsFixed(2)}) has been '
          'sent to the ${AppState.instance.churchName} community store.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return PillarScaffold(
      accent: _accent,
      icon: Icons.shopping_basket_outlined,
      eyebrow: 'Pillar · Community Store',
      title: 'Grocery Store',
      tagline: 'Shop essentials at member prices — run by your church.',
      heroImage: 'assets/images/grocery_hero.jpg',
      bottomBar: _itemCount == 0 ? null : _checkoutBar(),
      children: [
        Text('TODAY\'S ESSENTIALS', style: AppText.eyebrow),
        const SizedBox(height: Insets.lg),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _catalog.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: Insets.lg,
            crossAxisSpacing: Insets.lg,
            childAspectRatio: 0.66,
          ),
          itemBuilder: (context, i) => _productCard(_catalog[i]),
        ),
      ],
    );
  }

  Widget _productCard(_Product p) {
    final qty = _cart[p.name] ?? 0;
    return FeatureCard(
      padding: const EdgeInsets.all(Insets.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(Insets.sm),
              decoration: BoxDecoration(
                color: AppColors.canvasSoft,
                borderRadius: Corners.rSm,
              ),
              child: Image.asset(
                p.image,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          const SizedBox(height: Insets.sm),
          Text(p.name, style: AppText.bodyMdStrong),
          Text(p.unit, style: AppText.bodySm),
          const SizedBox(height: Insets.sm),
          Row(
            children: [
              Expanded(
                child: Text('R${p.price.toStringAsFixed(2)}',
                    style: AppText.bodyMdStrong.copyWith(color: _accent)),
              ),
              if (qty == 0)
                _circleBtn(Icons.add, () => _add(p))
              else
                Row(
                  children: [
                    _circleBtn(Icons.remove, () => _remove(p), outline: true),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
                      child: Text('$qty', style: AppText.bodyMdStrong),
                    ),
                    _circleBtn(Icons.add, () => _add(p)),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap, {bool outline = false}) {
    return InkWell(
      borderRadius: BorderRadius.circular(Corners.full),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: outline ? Colors.transparent : _accent,
          shape: BoxShape.circle,
          border: outline ? Border.all(color: AppColors.hairline) : null,
        ),
        child: Icon(icon,
            size: 18, color: outline ? AppColors.ink : Colors.white),
      ),
    );
  }

  Widget _checkoutBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            Insets.xxxl, Insets.sm, Insets.xxxl, Insets.lg),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$_itemCount items', style: AppText.bodySm),
                Text('R${_total.toStringAsFixed(2)}',
                    style: AppText.displaySm),
              ],
            ),
            const SizedBox(width: Insets.lg),
            Expanded(
              child: ElevatedButton(
                onPressed: _checkout,
                style: ElevatedButton.styleFrom(backgroundColor: _accent),
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
