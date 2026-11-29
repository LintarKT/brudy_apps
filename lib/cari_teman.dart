import 'package:flutter/material.dart';

// 'show' dipakai supaya warna/kelas lain di file-file itu tidak bentrok
import 'dashboard_chat.dart' show DashboardChatPage;
import 'profil_diri.dart' show ProfilePage;
import 'radar_page.dart'
    show RadarPage; // sesuaikan dengan nama file RadarPage-mu

// ---------- Warna ----------
const _navy = Color(0xFF1F2A52);
const _navy2 = Color(0xFF3F4BAA);
const _periwinkle = Color(0xFF8E9EEB);
const _grey = Color(0xFF7A8099);

// ---------- Data teman ----------
class _Friend {
  final String name;
  final String skills;
  final String time;
  final String image;
  const _Friend(this.name, this.skills, this.time, this.image);
}

const _friends = [
  _Friend(
    'Leon S Kennedy',
    'HTML, CSS',
    'Hari Ini\n08.24',
    'assets/images/leon.jpeg',
  ),
  _Friend(
    'Ada Wong',
    'Java, HTML',
    'Hari Ini\n08.24',
    'assets/images/adawong.jpeg',
  ),
  _Friend(
    'Claire Redfield',
    'HTML, CSS, Java Script',
    'Hari Ini\n08.24',
    'assets/images/claire.jpeg',
  ),
  _Friend(
    'Sherry Birkin',
    'Java, CSS',
    'Hari Ini\n08.24',
    'assets/images/sherry.jpeg',
  ),
];

class CariTemanPage extends StatefulWidget {
  const CariTemanPage({super.key});

  @override
  State<CariTemanPage> createState() => _CariTemanPageState();
}

class _CariTemanPageState extends State<CariTemanPage> {
  final _searchC = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final list = _friends
        .where((f) => f.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      extendBody: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFEAEDA8), Color(0xFFE6E6E6), _periwinkle],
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
              _buildToggle(),
              const SizedBox(height: 16),
              _buildSearch(),
              const SizedBox(height: 8),
              Expanded(
                child: list.isEmpty
                    ? const Center(
                        child: Text(
                          'Teman tidak ditemukan',
                          style: TextStyle(color: _grey, fontSize: 14),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                        itemCount: list.length,
                        itemBuilder: (_, i) => _FriendCard(
                          friend: list[i],
                          onTap: () {
                            // TODO: buka halaman profil kecocokan teman ini
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Profil ${list[i].name}')),
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomBar(),
    );
  }

  // ---------- Toggle "Cari Teman" / "Dengan Radar" ----------
  Widget _buildToggle() {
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
          item('Cari Teman', true, () {}),
          item(
            'Dengan Radar',
            false,
            () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const RadarPage()),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Kotak pencarian ----------
  Widget _buildSearch() {
    return Container(
      height: 48,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade500),
      ),
      child: TextField(
        controller: _searchC,
        onChanged: (v) => setState(() => _query = v),
        style: const TextStyle(color: _navy, fontSize: 14),
        cursorColor: _navy,
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, color: _navy, size: 24),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  // ---------- Bottom bar (sama dengan dashboard) ----------
  Widget _buildBottomBar() {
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

// ---------- Kartu teman ----------
class _FriendCard extends StatelessWidget {
  final _Friend friend;
  final VoidCallback onTap;
  const _FriendCard({required this.friend, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade600),
        ),
        child: Row(
          children: [
            // Foto dengan cincin gradasi
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [_navy, _periwinkle],
                ),
              ),
              child: ClipOval(
                child: Image.asset(
                  friend.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: Colors.white,
                    child: const Icon(Icons.person, color: _navy, size: 28),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    friend.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _navy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    friend.skills,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Align(
              alignment: Alignment.topRight,
              child: Text(
                friend.time,
                textAlign: TextAlign.left,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _navy,
                  height: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
