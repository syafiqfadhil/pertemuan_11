import 'package:flutter/material.dart';
import 'package:mobile_11/widgets/chat_widgets.dart';

/// [Materi 10] Latar ruang chat bermotif "doodle" tipis bertema kampus.
///
/// Digambar sendiri dengan CustomPainter memakai ikon Material bawaan Flutter
/// (bukan gambar latar WhatsApp). Tidak butuh file gambar / asset.
class ChatBackground extends StatelessWidget {
  final Widget child;

  const ChatBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // RepaintBoundary: latar TIDAK digambar ulang saat daftar pesan di-scroll
        const Positioned.fill(
          child: RepaintBoundary(
            child: ColoredBox(
              color: ChatColors.background,
              child: CustomPaint(painter: _DoodlePainter()),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _DoodlePainter extends CustomPainter {
  const _DoodlePainter();

  static const _icons = [
    Icons.school_outlined,
    Icons.menu_book_outlined,
    Icons.edit_outlined,
    Icons.chat_bubble_outline,
    Icons.lightbulb_outline,
    Icons.star_border,
    Icons.music_note_outlined,
    Icons.coffee_outlined,
    Icons.camera_alt_outlined,
    Icons.favorite_border,
    Icons.calculate_outlined,
    Icons.science_outlined,
  ];
  static const _cell = 64.0; // jarak antar ikon
  static const _size = 22.0; // ukuran ikon
  static const _color = Color(0x12000000); // hitam, transparan ±7%

  /// TextPainter dibuat sekali per ikon lalu dipakai ulang (hemat).
  static final List<TextPainter> _painters = _icons.map((icon) {
    return TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        // Ikon Material sebenarnya adalah huruf di font khusus
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          fontSize: _size,
          color: _color,
        ),
      ),
    )..layout();
  }).toList();

  @override
  void paint(Canvas canvas, Size size) {
    final rows = (size.height / _cell).ceil() + 1;
    final cols = (size.width / _cell).ceil() + 1;
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final i = (r * 7 + c * 3) % _painters.length; // pola acak tapi tetap
        final painter = _painters[i];
        final dx =
            c * _cell + (r.isOdd ? _cell / 2 : 0); // baris ganjil digeser
        final dy = r * _cell + 12;
        final angle = ((r + c) % 5 - 2) * 0.2; // sedikit miring
        canvas
          ..save()
          ..translate(dx, dy)
          ..rotate(angle);
        painter.paint(canvas, Offset(-painter.width / 2, -painter.height / 2));
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_DoodlePainter oldDelegate) => false; // motif tidak pernah berubah
}
