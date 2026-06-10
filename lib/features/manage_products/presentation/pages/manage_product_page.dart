import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_bloc.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_event.dart';
import 'package:ecommerce_user/features/manage_products/presentation/bloc/provider_product_state.dart';
import 'package:ecommerce_user/features/products/data/models/create_product_request.dart';
import 'package:ecommerce_user/features/products/data/models/discount_model.dart';
import 'package:ecommerce_user/features/products/data/models/update_product_request.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManageProductPage extends StatefulWidget {
  const ManageProductPage({super.key});

  @override
  State<ManageProductPage> createState() => _ManageProductPageState();
}

class _ManageProductPageState extends State<ManageProductPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProviderProductBloc>().add(const LoadAllProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Manage products'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, size: 22),
            onPressed: () => _showProductForm(context, null),
          ),
        ],
      ),
      body: BlocConsumer<ProviderProductBloc, ProviderProductState>(
        listener: (context, state) {
          state.whenOrNull(
            productCreated: (_) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Product created')),
              );
              context.read<ProviderProductBloc>().add(const LoadAllProducts());
            },
            productUpdated: (_) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Product updated')),
              );
              context.read<ProviderProductBloc>().add(const LoadAllProducts());
            },
            productDeleted: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Product deleted')),
              );
              context.read<ProviderProductBloc>().add(const LoadAllProducts());
            },
            error: (msg) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(msg))),
          );
        },
        builder: (context, state) => state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const _LoadingState(),
          productsLoaded: (products) => products.isEmpty
              ? _EmptyState(onAdd: () => _showProductForm(context, null))
              : _ProductList(
                  products: products,
                  onTap: (p) => context
                      .read<ProviderProductBloc>()
                      .add(LoadProductById(id: p.id)),
                ),
          productLoaded: (product) => _ProductDetail(
            product: product,
            onEdit: () => _showProductForm(context, product),
            onDelete: () => _confirmDelete(context, product.id),
          ),
          productCreated: (_) {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => context
                  .read<ProviderProductBloc>()
                  .add(const LoadAllProducts()),
            );
            return const _LoadingState();
          },
          productUpdated: (product) {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => context
                  .read<ProviderProductBloc>()
                  .add(const LoadAllProducts()),
            );
            return _ProductDetail(
              product: product,
              onEdit: () => _showProductForm(context, product),
              onDelete: () => _confirmDelete(context, product.id),
            );
          },
          productDeleted: () {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => context
                  .read<ProviderProductBloc>()
                  .add(const LoadAllProducts()),
            );
            return const _LoadingState();
          },
          error: (msg) => _ErrorState(message: msg),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, String productId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.cream,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Delete product?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.dangerText),
            onPressed: () {
              Navigator.pop(context);
              context
                  .read<ProviderProductBloc>()
                  .add(DeleteProduct(id: productId));
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showProductForm(BuildContext context, ProductEntity? existing) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => BlocProvider.value(
        value: context.read<ProviderProductBloc>(),
        child: _ProductFormSheet(existing: existing),
      ),
    );
  }
}

// ── Product List ──────────────────────────────────────────────────────────────

class _ProductList extends StatelessWidget {
  final List<ProductEntity> products;
  final ValueChanged<ProductEntity> onTap;
  const _ProductList({required this.products, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.amberClay,
      onRefresh: () async =>
          context.read<ProviderProductBloc>().add(const LoadAllProducts()),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        itemCount: products.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, i) => _ProductListCard(
          key: ValueKey(products[i].id),
          product: products[i],
          onTap: () => onTap(products[i]),
        ),
      ),
    );
  }
}

class _ProductListCard extends StatelessWidget {
  final ProductEntity product;
  final VoidCallback onTap;
  const _ProductListCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasImage = product.image.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 64,
                height: 64,
                color: AppColors.linen,
                child: hasImage
                    ? CachedNetworkImage(
                        imageUrl: product.image.first,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => const _ImgPlaceholder(),
                        errorWidget: (_, _, _) => const _ImgPlaceholder(),
                      )
                    : const _ImgPlaceholder(),
              ),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.espresso,
                          fontWeight: FontWeight.w600,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${product.price.toStringAsFixed(2)} · ${product.brand}',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.muted),
                  ),
                  const SizedBox(height: 6),
                  Wrap(spacing: 6, children: [
                    _BadgeChip(
                      label: 'Stock ${product.stock}',
                      bg: product.stock > 0
                          ? AppColors.successBg
                          : AppColors.dangerBg,
                      fg: product.stock > 0
                          ? AppColors.successText
                          : AppColors.dangerText,
                    ),
                    if (product.discount.isActive)
                      _BadgeChip(
                        label:
                            '${product.discount.discountPercentage.toStringAsFixed(0)}% OFF',
                        bg: AppColors.warningBg,
                        fg: AppColors.warningText,
                      ),
                    if (!product.isActive)
                      const _BadgeChip(
                        label: 'Inactive',
                        bg: AppColors.linen,
                        fg: AppColors.muted,
                      ),
                  ]),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, size: 18, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

// ── Product Detail ────────────────────────────────────────────────────────────

class _ProductDetail extends StatelessWidget {
  final ProductEntity product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const _ProductDetail(
      {required this.product, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image strip
          if (product.image.isNotEmpty)
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: product.image.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (_, i) => ClipRRect(
                  key: ValueKey(product.image[i]),
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: product.image[i],
                    width: 200,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => Container(
                        width: 200, color: AppColors.linen,
                        child: const _ImgPlaceholder()),
                    errorWidget: (_, _, _) => Container(
                        width: 200, color: AppColors.linen,
                        child: const _ImgPlaceholder()),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 16),

          // Name + price
          Text(product.name,
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: AppColors.espresso)),
          const SizedBox(height: 4),
          Row(children: [
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.amberClay,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            if (!product.isActive) ...[
              const SizedBox(width: 10),
              const _BadgeChip(
                  label: 'Inactive', bg: AppColors.linen, fg: AppColors.muted),
            ],
          ]),

          const SizedBox(height: 16),

          // Info table
          _InfoCard(children: [
            _InfoRow(label: 'Brand', value: product.brand),
            _InfoRow(label: 'Category', value: product.category),
            _InfoRow(label: 'Color', value: product.color),
            _InfoRow(label: 'Sizes', value: product.size.join(', ')),
            _InfoRow(label: 'Stock', value: '${product.stock}'),
            _InfoRow(
                label: 'Rating',
                value: product.rating.toStringAsFixed(1)),
            _InfoRow(label: 'Sales', value: '${product.salesCount}'),
          ]),

          if (product.description != null && product.description!.isNotEmpty) ...[
            const SizedBox(height: 14),
            const _SectionLabel('Description'),
            const SizedBox(height: 8),
            Text(product.description!,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted)),
          ],

          if (product.discount.isActive) ...[
            const SizedBox(height: 14),
            const _SectionLabel('Active discount'),
            const SizedBox(height: 8),
            _InfoCard(children: [
              _InfoRow(
                  label: 'Discount',
                  value:
                      '${product.discount.discountPercentage.toStringAsFixed(0)}%'),
              if (product.discount.discountStartDate != null)
                _InfoRow(
                    label: 'From',
                    value: _fmt(product.discount.discountStartDate!)),
              if (product.discount.discountEndDate != null)
                _InfoRow(
                    label: 'Until',
                    value: _fmt(product.discount.discountEndDate!)),
            ]),
          ],

          const SizedBox(height: 24),

          // Actions
          ElevatedButton(
            onPressed: onEdit,
            child: const Text('Edit product'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: onDelete,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.dangerText,
              side: BorderSide(
                  color: AppColors.dangerText.withValues(alpha: 0.4)),
            ),
            child: const Text('Delete product'),
          ),
        ],
      ),
    );
  }

  String _fmt(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

// ── Product Form Sheet ────────────────────────────────────────────────────────

class _ProductFormSheet extends StatefulWidget {
  final ProductEntity? existing;
  const _ProductFormSheet({this.existing});

  @override
  State<_ProductFormSheet> createState() => _ProductFormSheetState();
}

class _ProductFormSheetState extends State<_ProductFormSheet> {
  late final TextEditingController _name;
  late final TextEditingController _price;
  late final TextEditingController _color;
  late final TextEditingController _sizes;
  late final TextEditingController _description;
  late final TextEditingController _images;
  late final TextEditingController _stock;
  late final TextEditingController _brand;
  late final TextEditingController _category;
  late final TextEditingController _discountPct;
  bool _isActive = true;
  bool _hasDiscount = false;
  DateTime? _discountStart;
  DateTime? _discountEnd;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final p = widget.existing;
    _name = TextEditingController(text: p?.name ?? '');
    _price = TextEditingController(
        text: p != null ? p.price.toString() : '');
    _color = TextEditingController(text: p?.color ?? '');
    _sizes = TextEditingController(text: p?.size.join(', ') ?? '');
    _description = TextEditingController(text: p?.description ?? '');
    _images = TextEditingController(text: p?.image.join(', ') ?? '');
    _stock = TextEditingController(
        text: p != null ? p.stock.toString() : '');
    _brand = TextEditingController(text: p?.brand ?? '');
    _category = TextEditingController(text: p?.category ?? '');
    _discountPct = TextEditingController(
        text: (p?.discount.isActive ?? false)
            ? p!.discount.discountPercentage.toStringAsFixed(0)
            : '');
    _isActive = p?.isActive ?? true;
    _hasDiscount = p?.discount.isActive ?? false;
    _discountStart = p?.discount.discountStartDate;
    _discountEnd = p?.discount.discountEndDate;
  }

  @override
  void dispose() {
    for (final c in [
      _name, _price, _color, _sizes, _description,
      _images, _stock, _brand, _category, _discountPct
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final name = _name.text.trim();
    final price = double.tryParse(_price.text.trim());
    final stock = int.tryParse(_stock.text.trim());
    final color = _color.text.trim();
    final sizes = _sizes.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    final images = _images.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    final brand = _brand.text.trim();
    final category = _category.text.trim().toLowerCase();
    final description = _description.text.trim();

    if (!_isEdit &&
        (name.isEmpty || price == null || stock == null || color.isEmpty ||
            sizes.isEmpty || images.isEmpty || brand.isEmpty ||
            category.isEmpty || description.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    DiscountModel? discount;
    if (_hasDiscount) {
      if (_discountStart == null || _discountEnd == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Select discount start and end dates')),
        );
        return;
      }
      discount = DiscountModel(
        isActive: true,
        discountPercentage:
            double.tryParse(_discountPct.text.trim()) ?? 0,
        discountStartDate: _discountStart,
        discountEndDate: _discountEnd,
      );
    } else if (_isEdit && (widget.existing?.discount.isActive ?? false)) {
      discount = DiscountModel(
        isActive: false,
        discountPercentage: 0,
        discountStartDate: DateTime.now(),
        discountEndDate: DateTime.now(),
      );
    }

    Navigator.pop(context);

    if (_isEdit) {
      context.read<ProviderProductBloc>().add(UpdateProduct(
            id: widget.existing!.id,
            request: UpdateProductRequest(
              name: name.isNotEmpty ? name : null,
              price: price,
              color: color.isNotEmpty ? color : null,
              size: sizes.isNotEmpty ? sizes : null,
              description: description.isNotEmpty ? description : null,
              image: images.isNotEmpty ? images : null,
              stock: stock,
              brand: brand.isNotEmpty ? brand : null,
              category: category.isNotEmpty ? category : null,
              discount: discount,
              isActive: _isActive != widget.existing!.isActive ? _isActive : null,
            ),
          ));
    } else {
      context.read<ProviderProductBloc>().add(CreateProduct(
            request: CreateProductRequest(
              name: name,
              price: price!,
              color: color,
              size: sizes,
              description: description,
              image: images,
              stock: stock!,
              brand: brand,
              category: category,
              discount: discount,
            ),
          ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        24, 20, 24, MediaQuery.of(context).viewInsets.bottom + 32),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.sand,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              _isEdit ? 'Edit product' : 'New product',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: AppColors.espresso),
            ),
            const SizedBox(height: 24),

            _field('Name', _name, hint: 'Product name'),
            _field('Price', _price,
                hint: '99.99', keyboard: TextInputType.number),
            _field('Brand', _brand, hint: 'Brand name'),
            _field('Category', _category, hint: 'tech, fashion…'),
            _field('Color', _color, hint: 'Black'),
            _field('Sizes', _sizes, hint: 'S, M, L, XL'),
            _field('Image URLs', _images,
                hint: 'https://…, https://…', maxLines: 2),
            _field('Stock', _stock,
                hint: '50', keyboard: TextInputType.number),
            _field('Description', _description,
                hint: 'Describe the product…', maxLines: 3),

            const SizedBox(height: 4),

            if (_isEdit) ...[
              _toggle('Active', _isActive,
                  (v) => setState(() => _isActive = v)),
            ],

            _toggle('Has discount', _hasDiscount,
                (v) => setState(() => _hasDiscount = v)),

            if (_hasDiscount) ...[
              const SizedBox(height: 8),
              _field('Discount %', _discountPct,
                  hint: '10', keyboard: TextInputType.number),
              _dateTile('Start date', _discountStart, (d) {
                setState(() => _discountStart = d);
              }),
              _dateTile('End date', _discountEnd, (d) {
                setState(() => _discountEnd = d);
              }),
            ],

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _submit,
              child: Text(_isEdit ? 'Save changes' : 'Create product'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl,
      {String? hint,
      TextInputType keyboard = TextInputType.text,
      int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel(label),
          const SizedBox(height: 8),
          TextField(
            controller: ctrl,
            keyboardType: maxLines > 1 ? TextInputType.multiline : keyboard,
            maxLines: maxLines,
            textInputAction:
                maxLines > 1 ? TextInputAction.newline : TextInputAction.next,
            style: const TextStyle(color: AppColors.espresso, fontSize: 15),
            decoration: InputDecoration(hintText: hint),
          ),
        ],
      ),
    );
  }

  Widget _toggle(String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.espresso)),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.amberClay,
          ),
        ],
      ),
    );
  }

  Widget _dateTile(
      String label, DateTime? value, ValueChanged<DateTime> onPicked) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        value == null
            ? label
            : '$label: ${value.year}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}',
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: value == null ? AppColors.muted : AppColors.espresso),
      ),
      trailing: const Icon(Icons.calendar_today_outlined,
          size: 18, color: AppColors.muted),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime.now().subtract(const Duration(days: 1)),
          lastDate: DateTime.now().add(const Duration(days: 730)),
        );
        if (picked != null) onPicked(picked);
      },
    );
  }
}

// ── Shared Widgets ────────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final List<Widget> children;
  const _InfoCard({required this.children});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        children: children
            .asMap()
            .entries
            .expand((e) => [
                  e.value,
                  if (e.key < children.length - 1)
                    const Divider(
                        height: 1, thickness: 0.5, color: AppColors.sand,
                        indent: 16, endIndent: 16),
                ])
            .toList(),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(label,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.muted)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(value,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.espresso)),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: Theme.of(context)
            .textTheme
            .labelLarge
            ?.copyWith(color: AppColors.muted, letterSpacing: 0.5));
  }
}

class _BadgeChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  const _BadgeChip(
      {required this.label, required this.bg, required this.fg});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg, borderRadius: BorderRadius.circular(6)),
      child: Text(label,
          style: TextStyle(
              fontSize: 10, fontWeight: FontWeight.w600, color: fg)),
    );
  }
}

class _ImgPlaceholder extends StatelessWidget {
  const _ImgPlaceholder();
  @override
  Widget build(BuildContext context) => const Center(
        child:
            Icon(Icons.shopping_bag_outlined, size: 24, color: AppColors.sand),
      );
}

// ── States ────────────────────────────────────────────────────────────────────

class _LoadingState extends StatelessWidget {
  const _LoadingState();
  @override
  Widget build(BuildContext context) => const Center(
        child: CircularProgressIndicator(
            strokeWidth: 2, color: AppColors.amberClay),
      );
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyState({required this.onAdd});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 48, color: AppColors.sand),
            const SizedBox(height: 12),
            Text('No products yet',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add first product'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_outlined, size: 40, color: AppColors.sand),
            const SizedBox(height: 12),
            Text(message,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => context
                  .read<ProviderProductBloc>()
                  .add(const LoadAllProducts()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
