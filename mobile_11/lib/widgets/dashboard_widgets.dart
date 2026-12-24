import 'package:flutter/material.dart';
import 'package:mobile_11/models/activity.dart';
import 'package:mobile_11/utils/chat_format.dart';

/// [Materi 10] Widget penyusun Dashboard baru (kartu, statistik, aksi cepat).

const _hijau = Color(0xFF008069);

/// Warna pastel dari sebuah warna (untuk latar ikon)
Color pastel(Color c) => Color.lerp(c, Colors.white, 0.85)!;

/// Judul kecil di atas setiap bagian ("Statistik", "Aktivitas Terbaru", ...)
class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Kartu putih membulat dengan bayangan tipis. Bisa diketuk jika [onTap] diisi.
class DashboardCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  const DashboardCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(14),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 1,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Ikon di dalam lingkaran pastel
class IconBubble extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const IconBubble({
    super.key,
    required this.icon,
    this.color = _hijau,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: pastel(color), shape: BoxShape.circle),
      child: Icon(icon, color: color, size: size * 0.5),
    );
  }
}

/// Kartu statistik: ikon, angka besar, label, keterangan kecil
class StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  final String caption;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.caption,
    this.color = _hijau,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 2),
          Text(
            caption,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

/// Tombol kotak "Aksi Cepat": ikon + label pendek
class QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const QuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      child: Column(
        children: [
          Icon(icon, color: _hijau, size: 26),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(fontSize: 11.5, height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// Satu baris "Aktivitas Terbaru"
class ActivityTile extends StatelessWidget {
  final RecentActivity activity;
  final VoidCallback onTap;

  const ActivityTile({super.key, required this.activity, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isChat = activity.kind == ActivityKind.chat;
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      leading: IconBubble(
        icon: isChat ? Icons.chat_outlined : Icons.notifications_none,
        color: isChat ? _hijau : Colors.orange.shade800,
        size: 40,
      ),
      title: Text(
        activity.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: activity.unread ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        activity.subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        formatWaktuDaftar(activity.time),
        style: TextStyle(
          fontSize: 12,
          color: activity.unread ? _hijau : Colors.black45,
        ),
      ),
    );
  }
}
