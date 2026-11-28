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
              const SizedBox(height: 24),
              const Text(
                'BRUDY',
                style: TextStyle(
                  fontSize: 40,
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
                          style: TextStyle(color: _grey, fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildFab(),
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
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? _navy : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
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
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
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
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.shade500),
      ),
      child: TextField(
        controller: _searchC,
        onChanged: (v) => setState(() => _query = v),
        style: const TextStyle(color: _navy, fontSize: 16),
        cursorColor: _navy,
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, color: _navy, size: 28),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  // ---------- Tombol tengah ----------
  Widget _buildFab() {
    return Container(
      width: 84,
      height: 84,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFA9B8F0),
      ),
      padding: const EdgeInsets.all(7),
      child: FloatingActionButton(
        elevation: 0,
        backgroundColor: _navy,
        shape: const CircleBorder(),
        onPressed: () => Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const CariTemanPage()),
        ),
        child: const Icon(
          Icons.add_comment_outlined,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }

  // ---------- Bottom bar ----------
  Widget _buildBottomBar() {
    return Container(
      height: 90,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        gradient: LinearGradient(colors: [_navy, _navy2]),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const DashboardChatPage()),
            ),
            icon: const Icon(
              Icons.chat_bubble_outline,
              color: Colors.white,
              size: 38,
            ),
          ),
          const SizedBox(width: 80), // ruang untuk tombol tengah
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            ),
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Colors.white,
              size: 42,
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
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.grey.shade600),
        ),
        child: Row(
          children: [
            // Foto dengan cincin gradasi
            Container(
              width: 82,
              height: 82,
              padding: const EdgeInsets.all(4),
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
                    child: const Icon(Icons.person, color: _navy, size: 36),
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
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: _navy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    friend.skills,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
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
                  fontSize: 14,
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
