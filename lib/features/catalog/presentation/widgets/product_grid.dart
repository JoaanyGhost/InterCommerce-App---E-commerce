import 'package:flutter/material.dart';
import '../../../../app/theme/colors.dart';
import '../../domain/entities/product.dart';
import 'product_card.dart';

class ProductGrid extends StatefulWidget {
  final List<Product> products;
  final bool hasMore;
  final VoidCallback onLoadMore;

  const ProductGrid({
    super.key,
    required this.products,
    required this.hasMore,
    required this.onLoadMore,
  });

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  bool _isLoadingMore = false;

  @override
  void didUpdateWidget(ProductGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset loading flag when products change
    if (oldWidget.products.length != widget.products.length) {
      _isLoadingMore = false;
    }
  }

  void _loadMore() {
    if (!_isLoadingMore && widget.hasMore) {
      setState(() {
        _isLoadingMore = true;
      });
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: widget.products.length + (widget.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        // Load more indicator
        if (index == widget.products.length) {
          // Trigger load more when reaching the end
          if (!_isLoadingMore) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _loadMore();
            });
          }
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        return ProductCard(product: widget.products[index]);
      },
    );
  }
}
