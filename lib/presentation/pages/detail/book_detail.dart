<<<<<<< HEAD
﻿// lib/presentation/pages/detail/book_detail.dart
=======
﻿import 'dart:async';
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../application/state/app_state.dart';
import '../../../core/utils/money.dart';
<<<<<<< HEAD
import '../../../data/datasources/memory.dart' show Review;
import '../../../domain/entities/entities.dart';

/// Alias để các nơi gọi BookDetail(book: ...) không bị lỗi
class BookDetail extends StatelessWidget {
  final Book book;
  const BookDetail({super.key, required this.book});
  @override
  Widget build(BuildContext context) => BookDetailPage(book: book);
}

class BookDetailPage extends StatelessWidget {
  final Book book;
  const BookDetailPage({super.key, required this.book});
=======
import '../../../data/datasources/memory.dart' show MemoryDataSource;
import '../../../domain/entities/entities.dart';

class BookDetail extends StatefulWidget {
  final Book book;
  const BookDetail({super.key, required this.book});

  @override
  State<BookDetail> createState() => _BookDetailState();
}

class _BookDetailState extends State<BookDetail> {
  final TextEditingController _cmtCtl = TextEditingController();
  int _rating = 5;

  @override
  void dispose() {
    _cmtCtl.dispose();
    super.dispose();
  }
>>>>>>> 53014f7 (chore: initial commit (Flutter project))

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
<<<<<<< HEAD
    final inWish = app.inWishlist(book.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết sách'),
        actions: [
          IconButton(
            onPressed: () => app.toggleWishlist(book.id),
            icon: Icon(inWish ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Ảnh + title
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                book.image,
                width: 180,
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image_outlined, size: 120),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            book.title,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(book.author.isNotEmpty ? book.author : '—',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                formatVnd(book.salePrice),
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(width: 8),
              if (book.salePercent > 0)
                Text(
                  formatVnd(book.price),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        decoration: TextDecoration.lineThrough,
                      ),
                ),
              const Spacer(),
              Chip(
                label: Text(book.category),
                avatar: const Icon(Icons.category_outlined, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Mô tả
          if (book.description.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  book.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
          const SizedBox(height: 12),

          // Review (demo từ datasource bộ nhớ)
          FutureBuilder<List<Review>>(
            future: _loadReviews(context, book.id),
            builder: (context, snap) {
              final has = snap.connectionState == ConnectionState.done &&
                  snap.hasData &&
                  snap.data != null;
              final reviews =
                  has ? (snap.data as List<Review>) : const <Review>[];

              if (reviews.isEmpty) {
                return const Card(
                  child: ListTile(
                    leading: Icon(Icons.reviews_outlined),
                    title: Text('Chưa có đánh giá'),
                  ),
                );
              }

              return Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Đánh giá',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      ...reviews.map(
                        (r) => ListTile(
                          leading: CircleAvatar(
                            child: Text(r.rating.toString()),
                          ),
                          title: Text(r.text),
                          subtitle: Text(r.createdAt.toLocal().toString()),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          // Nút thêm vào giỏ
          FilledButton.icon(
            onPressed: () => app.addToCart(book),
            icon: const Icon(Icons.add_shopping_cart_outlined),
            label: const Text('Thêm vào giỏ'),
          ),
        ],
      ),
    );
  }

  Future<List<Review>> _loadReviews(BuildContext context, String bookId) async {
    final ds = context.read<AppState>().ds;
    return ds.loadReviews(bookId);
  }
=======
    final liked = app.wishlistIds.contains(widget.book.id);

    // Padding đáy để tránh đè lên 2 nút bottom bar
    final bottomPad =
        MediaQuery.of(context).padding.bottom + kBottomNavigationBarHeight + 24;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            tooltip: liked ? 'Bỏ khỏi yêu thích' : 'Thêm vào yêu thích',
            icon: Icon(liked ? Icons.favorite : Icons.favorite_border),
            onPressed: () => app.toggleWishlist(widget.book.id),
          ),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: Future.wait([
          app.getAverageRating(widget.book.id),
          app.getReviews(widget.book.id),
        ]),
        builder: (context, snap) {
          final has =
              snap.connectionState == ConnectionState.done && snap.hasData;
          final avg = has ? (snap.data![0] as double) : 0.0;
          final reviews =
              has ? (snap.data![1] as List<Review>) : const <Review>[];

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, 16, 16, bottomPad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ảnh + badge giá (giá SALE)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 4 / 3,
                        child: MemoryDataSource.safeImage(
                          widget.book.image,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            formatVnd(widget.book.salePrice),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      if (widget.book.salePercent > 0)
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.redAccent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '-${widget.book.salePercent}%',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Tên + tác giả
                Text(
                  widget.book.title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.book.author,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 12),

                // Giá chi tiết (sale + gạch giá gốc)
                Row(
                  children: [
                    Text(
                      formatVnd(widget.book.salePrice),
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    if (widget.book.salePercent > 0) ...[
                      const SizedBox(width: 8),
                      Text(
                        formatVnd(widget.book.price),
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.black45,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),

                // Giới thiệu (Book.description là non-nullable)
                if (widget.book.description.isNotEmpty) ...[
                  const Text('Giới thiệu',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(widget.book.description),
                  const SizedBox(height: 12),
                ],

                // Rating trung bình + số lượng
                Row(
                  children: [
                    ...List.generate(
                      5,
                      (i) => Icon(
                        i < avg.round() ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(avg.toStringAsFixed(1)),
                    const SizedBox(width: 6),
                    Text(
                      '(${reviews.length} đánh giá)',
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                const Text('Bình luận',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),

                if (snap.connectionState != ConnectionState.done)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (reviews.isEmpty)
                  const Text('Chưa có bình luận. Hãy là người đầu tiên!')
                else
                  ...reviews.reversed.map(
                    (r) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(child: Text(r.rating.toString())),
                      title: Text(r.text),
                      subtitle: Text(
                        r.createdAt.toLocal().toString(),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),

                const SizedBox(height: 12),

                // Form đánh giá nhanh
                Row(
                  children: [
                    const Text('Đánh giá: '),
                    ...List.generate(5, (i) {
                      final idx = i + 1;
                      return IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => setState(() => _rating = idx),
                        icon: Icon(
                          idx <= _rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                        ),
                      );
                    }),
                  ],
                ),
                TextField(
                  controller: _cmtCtl,
                  decoration: const InputDecoration(
                    hintText: 'Viết bình luận...',
                    border: OutlineInputBorder(),
                  ),
                  minLines: 1,
                  maxLines: 3,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () async {
                      final text = _cmtCtl.text.trim();
                      if (text.isEmpty) return;
                      await app.addReview(widget.book.id, _rating, text);
                      _cmtCtl.clear();
                      if (mounted) setState(() {});
                    },
                    child: const Text('Gửi'),
                  ),
                ),
              ],
            ),
          );
        },
      ),

      // Hai nút dưới
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => app.addOne(widget.book),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                child: const Text('Thêm vào giỏ'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  await app.buyNow(widget.book);
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Đã mua ngay 1 cuốn')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                child: const Text('Mua ngay'),
              ),
            ),
          ],
        ),
      ),
    );
  }
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
}
