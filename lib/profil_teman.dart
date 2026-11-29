import 'package:flutter/material.dart';

// 'show' dipakai supaya warna/kelas lain di file-file itu tidak bentrok
import 'cari_teman.dart' show CariTemanPage;
import 'chatroom_page.dart' show ChatRoomPage;
import 'dashboard_chat.dart' show DashboardChatPage;
import 'profil_diri.dart' show ProfilePage;

// ---------- Warna ----------
const _navy = Color(0xFF1F2F57);

class ProfilTemanPage extends StatelessWidget {
  static const _styles = ['1-on-1', 'Study Group', 'Fokus Sunyi', 'WFC'];

  final String name;
  final String image;
  final int match;
  final Color ringColor;
  final List<String> concentrations;
  final String learningStyle;

  const ProfilTemanPage({
    super.key,
    required this.name,
    required this.image,
    required this.match,
    required this.ringColor,
    required this.concentrations,
    required this.learningStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: _buildBottomBar(context),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFEAEAB8),
              Color(0xFFF7F7F0),
              Color(0xFFEDEEF9),
              Color(0xFF9DAEF0),
            ],
            stops: [0.0, 0.25, 0.65, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Column(
                  children: [
                    // ---------- Judul + tombol kembali ----------
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.maybePop(context),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: _navy,
                            size: 22,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: _navy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48), // penyeimbang tombol kembali
                      ],
                    ),
                    const SizedBox(height: 24),

                    // ---------- Foto dengan cincin ----------
                    Container(
                      width: 180,
                      height: 180,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ringColor,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: Colors.white,
                            child: const Icon(
                              Icons.person,
                              color: _navy,
                              size: 80,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Kecocokan : $match%',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: _navy,
                      ),
                    ),
                    const SizedBox(height: 36),

                    // ---------- Academic & Learning ----------
                    const Text(
                      'Academic & Learning',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _navy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: _navy, width: 1.2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _Label('Konsentrasi Belajar'),
                          const SizedBox(height: 8),
                          _PillField(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final c in concentrations) _Chip(label: c),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          const _Label('Gaya Belajar'),
                          const SizedBox(height: 8),
                          _PillField(
                            child: Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                for (final s in _styles)
                                  s == learningStyle
                                      ? _Chip(label: s)
                                      : Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 8,
                                          ),
                                          child: Text(
                                            s,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: _navy,
                                            ),
                                          ),
                                        ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // ---------- Tombol Kirim Pesan ----------
                    _GradientButton(
                      text: 'Kirim Pesan',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatRoomPage(
                            peerName: name,
                            peerImage: image,
                            isOnline: true,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------- Bottom bar (sama dengan halaman lain) ----------
  Widget _buildBottomBar(BuildContext context) {
    return SizedBox(
      height: 92,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 70,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF202F55), Color(0xFF4565B8)],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.white60,
                    size: 28,
                  ),
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardChatPage(),
                    ),
                  ),
                ),
                const SizedBox(width: 40),
                IconButton(
                  icon: const Icon(
                    Icons.person_outline,
                    color: Colors.white60,
                    size: 28,
                  ),
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const ProfilePage()),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF202F55), Color(0xFF4565B8)],
                ),
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.add_comment_outlined,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const CariTemanPage()),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Komponen kecil ----------
class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.bold,
      color: _navy,
    ),
  );
}

class _PillField extends StatelessWidget {
  final Widget child;
  const _PillField({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _navy, width: 1.2),
      ),
      child: child,
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 8, top: 7, bottom: 7),
      decoration: BoxDecoration(
        color: _navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.close, color: Colors.white, size: 14),
        ],
      ),
    );
  }
}

class _GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const _GradientButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(24));

    return Container(
      width: double.infinity,
      height: 64,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          colors: [Color(0xFF1F2F57), Color(0xFF4A69BD)],
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
