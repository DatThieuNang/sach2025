import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
<<<<<<< HEAD

=======
>>>>>>> 53014f7 (chore: initial commit (Flutter project))
import '../../application/state/app_state.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

<<<<<<< HEAD
  String timeLabel(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'vừa xong';
    if (diff.inMinutes < 60) return '${diff.inMinutes} phút trước';
    if (diff.inHours < 24) return '${diff.inHours} giờ trước';
    return '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/'
        '${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, app, _) {
        final items = app.notifications;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Thông báo'),
            actions: [
              if (app.unreadNoti > 0)
                TextButton(
                  onPressed: () => context.read<AppState>().markAllRead(),
                  child: const Text('Đánh dấu đã đọc',
                      style: TextStyle(color: Colors.white)),
                ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // ListView phải đặt trong Expanded
                Expanded(
                  child: items.isEmpty
                      ? const Center(child: Text('Chưa có thông báo'))
                      : ListView.separated(
                          itemCount: items.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, i) {
                            final n = items[i];
                            return ListTile(
                              leading: Icon(
                                n.read
                                    ? Icons.notifications
                                    : Icons.notifications_active,
                              ),
                              title: Text(n.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                              subtitle:
                                  Text('${n.body}\n${timeLabel(n.createdAt)}'),
                              isThreeLine: true,
                              onTap: () =>
                                  context.read<AppState>().markOneRead(n.id),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),

          // Thêm nhanh 1 thông báo mẫu để test
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              context.read<AppState>().addNotification(
                    'Khuyến mãi',
                    'Nhập mã SPORT10 để giảm 10% đơn hàng hôm nay!',
                  );
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
=======
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final items = app.notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông báo'),
        actions: [
          if (app.unreadNoti > 0)
            TextButton(
              onPressed: () => context.read<AppState>().markAllRead(),
              child: const Text('Đánh dấu đã đọc'),
            ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: Text('Chưa có thông báo'))
          : ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final n = items[i];
                return ListTile(
                  leading: Icon(
                    n.read ? Icons.notifications : Icons.notifications_active,
                    color: n.read ? null : Colors.redAccent,
                  ),
                  title: Text(n.title,
                      style: TextStyle(
                        fontWeight: n.read ? FontWeight.w400 : FontWeight.w600,
                      )),
                  subtitle: Text(n.body),
                  trailing: Text(
                    timeLabel(n.createdAt),
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  onTap: () => context.read<AppState>().markOneRead(n.id),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // demo: tự tạo 1 thông báo để test nhanh
          context.read<AppState>().addNotification(
                'Khuyến mãi mới',
                'Nhập mã FIT30 để giảm tới 50k!',
              );
        },
        icon: const Icon(Icons.add_alert),
        label: const Text('Tạo thông báo (demo)'),
      ),
    );
  }

  String timeLabel(DateTime dt) {
    final now = DateTime.now();
    final d = now.difference(dt);
    if (d.inMinutes < 1) return 'vừa xong';
    if (d.inMinutes < 60) return '${d.inMinutes} phút';
    if (d.inHours < 24) return '${d.inHours} giờ';
    return '${d.inDays} ngày';
  }
}


>>>>>>> 53014f7 (chore: initial commit (Flutter project))
