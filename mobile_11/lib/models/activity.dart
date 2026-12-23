import 'package:mobile_11/models/app_notification.dart';
import 'package:mobile_11/models/chat.dart';

/// Jenis aktivitas: pesan chat atau notifikasi dari web admin.
enum ActivityKind { chat, notification }

/// [Materi 10] Satu baris "Aktivitas Terbaru" di Dashboard:
/// gabungan pesan chat terakhir & notifikasi terbaru, diurutkan dari yang paling baru.
class RecentActivity {
  final ActivityKind kind;
  final DateTime time;
  final String title;
  final String subtitle;
  final bool unread;

  /// Data asli, dipakai saat baris diketuk (buka ruang chat / detail notifikasi)
  final Conversation? chat;
  final AppNotification? notification;

  const RecentActivity({
    required this.kind,
    required this.time,
    required this.title,
    required this.subtitle,
    required this.unread,
    this.chat,
    this.notification,
  });

  /// Gabungkan, urutkan terbaru dulu, ambil [limit] teratas.
  static List<RecentActivity> merge({
    required List<Conversation> chats,
    required List<AppNotification> notifications,
    int limit = 3,
  }) {
    final all = <RecentActivity>[
      for (final c in chats)
        if (c.lastMessage != null)
          RecentActivity(
            kind: ActivityKind.chat,
            time: c.lastMessage!.createdAt,
            title: c.title,
            subtitle:
                '${c.lastMessage!.isMine ? 'Anda: ' : ''}${c.lastMessage!.body}',
            unread: c.unreadCount > 0,
            chat: c,
          ),
      for (final n in notifications)
        RecentActivity(
          kind: ActivityKind.notification,
          time: n.createdAt,
          title: n.title,
          subtitle: n.body,
          unread: !n.isRead,
          notification: n,
        ),
    ];
    all.sort((a, b) => b.time.compareTo(a.time)); // terbaru dulu
    return all.take(limit).toList();
  }
}
