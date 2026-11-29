import 'package:flutter/material.dart';

// 'show' dipakai supaya warna/kelas lain di file-file itu tidak bentrok
import 'cari_teman.dart' show CariTemanPage;
import 'dashboard_chat.dart' show DashboardChatPage;
import 'profil_diri.dart' show ProfilePage;
import 'profil_teman.dart' show ProfilTemanPage;

// ---------- Warna ----------
const _navy = Color(0xFF1F2A52);
const _navy2 = Color(0xFF3F4BAA);
const _grey = Color(0xFF7A8099);
const _ringLight = Color(0xFFA9B8F0);

// ---------- Data ----------
class _RadarUser {
  final String name;
  final String skills;
  final int match;
  final int km;
  final String image;
  final Color ring; // warna cincin foto
  final Offset pos; // posisi relatif terhadap pusat radar (-1..1)
  final List<String> concentrations; // tampil di halaman profil
  final String learningStyle; // tampil di halaman profil

  const _RadarUser({
    required this.name,
    required this.skills,
    required this.match,
    required this.km,
    required this.image,
    required this.ring,
    required this.pos,
    this.concentrations = const [],
    this.learningStyle = '',
  });
}

// Muncul di radar DAN di daftar bawah (bisa diketuk)
const _users = [
  _RadarUser(
    name: 'Phillip Graves',
    skills: 'HTML, CSS',
    match: 90,
    km: 1,
    image: 'assets/images/graves.jpeg',
    ring: Color(0xFF1B5BDB),
    pos: Offset(0.73, 0.73),
    concentrations: ['HTML', 'CSS'],
    learningStyle: '1-on-1',
  ),
  _RadarUser(
    name: 'Kate Laswell',
    skills: 'HTML, CSS, Java Script',
    match: 100,
    km: 3,
    image: 'assets/images/kate.jpeg',
    ring: Color(0xFFFFB3B3),
    pos: Offset(0.50, -0.51),
    concentrations: ['Java', 'HTML', 'CSS'],
    learningStyle: '1-on-1',
  ),
];

// Hanya muncul di radar (ganti foto sesuai selera)
const _extraDots = [
  _RadarUser(
    name: '',
    skills: '',
    match: 0,
    km: 0,
    image: 'assets/images/chris.jpeg',
    ring: Color(0xFFB8B060),
    pos: Offset(-0.70, -0.21),
  ),
  _RadarUser(
    name: '',
    skills: '',
    match: 0,
    km: 0,
    image: 'assets/images/xavier.jpeg',
    ring: Color(0xFF00A82D),
    pos: Offset(0.05, 0.44),
  ),
];

// Buka halaman profil kecocokan
void _openProfile(BuildContext context, _RadarUser u) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ProfilTemanPage(
        name: u.name,
        image: u.image,
        match: u.match,
        ringColor: u.ring,
        concentrations: u.concentrations,
        learningStyle: u.learningStyle,
      ),
    ),
  );
}

// =====================================================
//                    HALAMAN RADAR
// =====================================================
class RadarPage extends StatelessWidget {
  const RadarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAEDA8), Color(0xFFE6E6E6), Color(0xFF8E9EEB)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Text(
                'BRUDY',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: _navy,
                ),
              ),
              const SizedBox(height: 16),
              _buildToggle(context),
              const SizedBox(height: 16),
              Expanded(child: _buildRadarCard()),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  // ---------- Toggle ----------
  Widget _buildToggle(BuildContext context) {
    Widget item(String text, bool selected, VoidCallback onTap) {
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? _navy : Colors.transparent,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : _navy,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade500),
      ),
      child: Row(
        children: [
          item(
            'Cari Teman',
            false,
            () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CariTemanPage()),
            ),
          ),
          item('Dengan Radar', true, () {}),
        ],
      ),
    );
  }

  // ---------- Panel radar + daftar ----------
  Widget _buildRadarCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
        border: Border.all(color: Colors.grey.shade400),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF8F8F6), Color(0xFFE3E7F8)],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
        children: [
          // Radar dibatasi lebarnya supaya tidak membengkak di layar lebar
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 340),
              child: const _RadarView(),
            ),
          ),
          const SizedBox(height: 16),
          for (final u in _users) _UserTile(user: u),
        ],
      ),
    );
  }

  // ---------- Bottom bar ----------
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
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
//                       RADAR
// =====================================================
class _RadarView extends StatelessWidget {
  const _RadarView();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, c) {
          final size = c.maxWidth;
          final center = size / 2;
          final radius = center * 0.95; // radius lingkaran terluar
          final avatar = size * 0.17;

          Widget place(_RadarUser u, {bool tappable = false}) {
            return Positioned(
              left: center + u.pos.dx * radius - avatar / 2,
              top: center + u.pos.dy * radius - avatar / 2,
              child: GestureDetector(
                onTap: tappable ? () => _openProfile(context, u) : null,
                child: _PhotoAvatar(image: u.image, ring: u.ring, size: avatar),
              ),
            );
          }

          return Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: _RadarPainter())),
              for (final d in _extraDots) place(d),
              for (final u in _users) place(u, tappable: true),
              // Pusat (kamu)
              Positioned(
                left: center - avatar * 0.65,
                top: center - avatar * 0.65,
                child: Container(
                  width: avatar * 1.3,
                  height: avatar * 1.3,
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _ringLight,
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [_navy, _navy2],
                      ),
                    ),
                    child: const Icon(
                      Icons.groups_2_outlined,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _navy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final center = size.center(Offset.zero);
    final r = size.width / 2 * 0.95;
    for (final f in [1.0, 0.73, 0.44]) {
      canvas.drawCircle(center, r * f, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------- Foto bulat dengan cincin berwarna ----------
class _PhotoAvatar extends StatelessWidget {
  final String image;
  final Color ring;
  final double size;
  const _PhotoAvatar({
    required this.image,
    required this.ring,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(shape: BoxShape.circle, color: ring),
      child: ClipOval(
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: Colors.white,
            child: const Icon(Icons.person, color: _navy),
          ),
        ),
      ),
    );
  }
}

// =====================================================
//              KARTU USER (BISA DIKETUK)
// =====================================================
class _UserTile extends StatelessWidget {
  final _RadarUser user;
  const _UserTile({required this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openProfile(context, user),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade500),
        ),
        child: Row(
          children: [
            _PhotoAvatar(image: user.image, ring: user.ring, size: 56),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          user.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _navy,
                          ),
                        ),
                      ),
                      Text(
                        '${user.km} KM',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _navy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    user.skills,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _grey,
                    ),
                  ),
                  Text(
                    'Kecocokan : ${user.match}%',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
