import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../application/state/app_state.dart';
import '../../domain/entities/entities.dart';
import '../../core/utils/money.dart';
<<<<<<< HEAD
=======
import '../../data/datasources/memory.dart' show MemoryDataSource;
>>>>>>> 53014f7 (chore: initial commit (Flutter project))

class OrderDetailPage extends StatelessWidget {
  final Order order;
  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final st = app.statusOf(order.id);
    final method = app.methodOf(order.id);
<<<<<<< HEAD
    final addr = app.address; // có thể null nếu người dùng chưa lưu

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết đơn hàng'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== Thông tin chung =====
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mã đơn: ${order.id}',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  _kv('Trạng thái', _statusText(st)),
                  _kv('Phương thức', method),
                  _kv(
                    'Ngày tạo',
                    '${order.createdAt.day.toString().padLeft(2, '0')}/'
                        '${order.createdAt.month.toString().padLeft(2, '0')}/'
                        '${order.createdAt.year}',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // ===== Địa chỉ giao =====
=======
    final addr = app.address; // demo: lấy địa chỉ hiện tại

    final Color stColor = switch (st) {
      OrderStatus.pending => Colors.orange,
      OrderStatus.paid => Colors.blue,
      OrderStatus.shipping => Colors.purple,
      OrderStatus.done => Colors.green,
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('Đơn #${order.id}'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (k) {
              final ap = context.read<AppState>();
              switch (k) {
                case 'paid':
                  ap.markPaid(order.id);
                  break;
                case 'ship':
                  ap.markShipping(order.id);
                  break;
                case 'done':
                  ap.markDone(order.id);
                  break;
                case 'adv':
                  ap.advanceOrder(order.id);
                  break;
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                  value: 'paid', child: Text('Đánh dấu ĐÃ THANH TOÁN')),
              PopupMenuItem(value: 'ship', child: Text('Đánh dấu ĐANG GIAO')),
              PopupMenuItem(value: 'done', child: Text('Hoàn tất đơn')),
              PopupMenuDivider(),
              PopupMenuItem(value: 'adv', child: Text('Tiến 1 bước')),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Trạng thái + thanh toán
          Row(
            children: [
              _badge('Trạng thái', st.name.toUpperCase(), stColor),
              const SizedBox(width: 8),
              _badge('Thanh toán', method, Colors.black54),
            ],
          ),
          const SizedBox(height: 12),

          // Địa chỉ giao
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: Text(addr?.fullName ?? 'Người nhận'),
              subtitle: Text(
                [
<<<<<<< HEAD
                  if ((addr?.phone ?? '').isNotEmpty) addr?.phone ?? '',
                  if ((addr?.line1 ?? '').isNotEmpty) addr?.line1 ?? '',
                  if ((addr?.city ?? '').isNotEmpty) addr?.city ?? '',
                ].join('  '),
              ),
              trailing: addr == null
                  ? const Icon(Icons.warning_amber_rounded,
                      color: Colors.orange)
                  : null,
=======
                  if ((addr?.phone ?? '').isNotEmpty) addr!.phone,
                  if ((addr?.line1 ?? '').isNotEmpty) addr!.line1,
                  if ((addr?.city ?? '').isNotEmpty) addr!.city,
                ].join('  '),
              ),
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
            ),
          ),
          const SizedBox(height: 12),

<<<<<<< HEAD
          // ===== Danh sách sản phẩm =====
          Text('Sản phẩm',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800)),
=======
          // Danh sách sản phẩm
          const Text('Sản phẩm', style: TextStyle(fontWeight: FontWeight.w800)),
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
          const SizedBox(height: 6),
          ...order.items.map(
            (it) => Card(
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
<<<<<<< HEAD
                  child: Image.network(
                    it.book.image,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.broken_image_outlined,
                      size: 40,
                    ),
                  ),
                ),
                title: Text(
                  it.book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text('x${it.qty} • ${formatVnd(it.book.salePrice)}'),
                trailing: Text(
                  formatVnd(it.lineTotal),
=======
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    child: MemoryDataSource.safeImage(it.book.image,
                        fit: BoxFit.cover),
                  ),
                ),
                title: Text(it.book.title,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text('${it.qty}  ${formatVnd(it.book.salePrice)}'),
                trailing: Text(
                  formatVnd(it.book.salePrice * it.qty),
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

<<<<<<< HEAD
          // ===== Tổng kết =====
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tổng kết',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  _kv('Tạm tính', formatVnd(_subtotal(order))),
                  _kv('Giảm giá', '- ' + formatVnd(_discount(order))),
                  _kv('Phí vận chuyển', formatVnd(_shippingFee(order))),
                  const Divider(height: 20),
                  _kv('Tổng cộng', formatVnd(order.total), bold: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // ===== Nút hành động =====
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Quay lại'),
          ),
          const SizedBox(height: 8),
=======
          // Tổng kết
          const Text('Tổng kết', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          _line('Tổng thanh toán', formatVnd(order.total), bold: true),

          const SizedBox(height: 16),
          if (st != OrderStatus.done)
            FilledButton.icon(
              onPressed: () => context.read<AppState>().advanceOrder(order.id),
              icon: const Icon(Icons.fast_forward),
              label: const Text('Tiến 1 bước trạng thái'),
            ),
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
        ],
      ),
    );
  }

<<<<<<< HEAD
  // ===== Helper =====

  String _statusText(OrderStatus st) {
    switch (st) {
      case OrderStatus.pending:
        return 'Chờ thanh toán';
      case OrderStatus.paid:
        return 'Đã thanh toán';
      case OrderStatus.shipping:
        return 'Đang giao';
      case OrderStatus.done:
        return 'Hoàn thành';
    }
  }

  int _subtotal(Order o) =>
      o.items.fold<int>(0, (s, it) => s + it.book.salePrice * it.qty);

  int _discount(Order o) {
    // Nếu trong dự án bạn có chiết khấu riêng cho Order, thay đổi logic ở đây
    final sub = _subtotal(o);
    final d = (sub - o.total) - _shippingFee(o);
    return d > 0 ? d : 0;
  }

  int _shippingFee(Order o) {
    // Nếu có field phí ship riêng, thay đổi logic này cho khớp
    // Ở đây giả định: total = subtotal - discount + shipping
    final sub = _subtotal(o);
    final disc = _discount(o);
    final fee = o.total - (sub - disc);
    return fee >= 0 ? fee : 0;
  }

  Widget _kv(String label, String value, {bool bold = false}) {
=======
  Widget _badge(String k, String v, Color c) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.12),
        border: Border.all(color: c.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          const Text(' ',
              style: TextStyle(fontSize: 12, color: Colors.transparent)),
          Text('$k: ',
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
          Text(v,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: c)),
        ],
      ),
    );
  }

  Widget _line(String label, String value, {bool bold = false}) {
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label)),
<<<<<<< HEAD
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
=======
          Text(value,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w500)),
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
        ],
      ),
    );
  }
}
<<<<<<< HEAD
=======

>>>>>>> 53014f7 (chore: initial commit (Flutter project))
