import 'package:material_ui/material_ui.dart';

// ============================================================
//  DATA MAHASISWA — ubah di sini jika ada yang perlu diganti
// ============================================================
const String kNama = 'Rilo Zidane Afrianta Tambunan';
const String kNamaPanggilan = 'Rilo';
const String kNim = '5053251048';
const String kKelas = 'Pemrograman Mobile - M';
const String kProdi = 'Rekayasa Perangkat Lunak';
const String kKampus = 'Institut Teknologi Sepuluh Nopember';
const String kFotoProfil = 'assets/images/profile.jpg';

const Color kPrimary = Color(0xFF1565C0);

void main() {
  runApp(const StudentDashboardApp());
}

// ------------------------------------------------------------
//  MaterialApp: konfigurasi aplikasi
// ------------------------------------------------------------
class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: kPrimary,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  // State yang dibagi antar halaman
  int _counter = 0;
  bool _isFavorite = false;

  void _increment() => setState(() => _counter++);

  void _decrement() {
    // Nilai minimum counter = 0
    if (_counter > 0) setState(() => _counter--);
  }

  void _reset() => setState(() => _counter = 0);

  void _toggleFavorite() => setState(() => _isFavorite = !_isFavorite);

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(
        counter: _counter,
        isFavorite: _isFavorite,
        onIncrement: _increment,
        onDecrement: _decrement,
        onReset: _reset,
        onToggleFavorite: _toggleFavorite,
      ),
      const CoursesPage(),
      ProfilePage(isFavorite: _isFavorite, onToggleFavorite: _toggleFavorite),
    ];

    const titles = ['Student Dashboard', 'My Courses', 'Profile'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[_selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Belum ada notifikasi baru')),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
//  HOME PAGE
// ------------------------------------------------------------
class HomePage extends StatelessWidget {
  final int counter;
  final bool isFavorite;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;
  final VoidCallback onToggleFavorite;

  const HomePage({
    super.key,
    required this.counter,
    required this.isFavorite,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Hello, $kNamaPanggilan!',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Welcome to Mobile Programming',
          style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
        ),
        const SizedBox(height: 16),
        ProfileCard(isFavorite: isFavorite, onToggleFavorite: onToggleFavorite),
        const SizedBox(height: 16),
        CounterCard(
          counter: counter,
          onIncrement: onIncrement,
          onDecrement: onDecrement,
          onReset: onReset,
        ),
        const SizedBox(height: 20),
        const Text(
          'Learning Menu',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const LearningMenuGrid(),
      ],
    );
  }
}

// Kartu profil (Card + Row + CircleAvatar)
class ProfileCard extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const ProfileCard({
    super.key,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: kPrimary,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 36,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 33,
                backgroundImage: AssetImage(kFotoProfil),
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kNama,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(kProdi, style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 2),
                  Text('NIM: $kNim', style: TextStyle(color: Colors.white70)),
                  Text('Kelas: $kKelas',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            IconButton(
              onPressed: onToggleFavorite,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.pinkAccent.shade100 : Colors.white,
                size: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Kartu counter interaktif
class CounterCard extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;

  const CounterCard({
    super.key,
    required this.counter,
    required this.onIncrement,
    required this.onDecrement,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Interactive Counter',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$counter',
              style: const TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.bold,
                color: kPrimary,
              ),
            ),
            if (counter == 0)
              Text(
                'Nilai minimum adalah 0',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _counterButton(
                  icon: Icons.remove,
                  onPressed: counter > 0 ? onDecrement : null,
                ),
                const SizedBox(width: 16),
                _counterButton(icon: Icons.add, onPressed: onIncrement),
                const SizedBox(width: 16),
                _counterButton(
                  icon: Icons.refresh,
                  onPressed: onReset,
                  filled: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _counterButton({
    required IconData icon,
    required VoidCallback? onPressed,
    bool filled = true,
  }) {
    return SizedBox(
      width: 64,
      height: 48,
      child: filled
          ? FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: kPrimary,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Icon(icon, size: 28),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Icon(icon, size: 26, color: kPrimary),
            ),
    );
  }
}

// ------------------------------------------------------------
//  Learning Menu (GridView) + data menu
// ------------------------------------------------------------
class MenuItemData {
  final String title;
  final IconData icon;
  final Color color;
  final Color bg;
  final List<String> items;

  const MenuItemData({
    required this.title,
    required this.icon,
    required this.color,
    required this.bg,
    required this.items,
  });
}

const List<MenuItemData> kMenus = [
  MenuItemData(
    title: 'Flutter',
    icon: Icons.code,
    color: Color(0xFF1565C0),
    bg: Color(0xFFE3EEFB),
    items: [
      'Pengenalan Flutter & Dart',
      'StatelessWidget vs StatefulWidget',
      'Layout: Column, Row, Stack',
      'State management dengan setState()',
    ],
  ),
  MenuItemData(
    title: 'Courses',
    icon: Icons.school,
    color: Color(0xFFE67E00),
    bg: Color(0xFFFFF1DC),
    items: [
      'Pemrograman Mobile',
      'Design & Analysis of Algorithms',
      'Pemrograman Web',
      'Teori Graf',
    ],
  ),
  MenuItemData(
    title: 'Materials',
    icon: Icons.menu_book,
    color: Color(0xFF2E7D32),
    bg: Color(0xFFE4F4E6),
    items: [
      'Modul 1 - Setup Flutter SDK',
      'Modul 2 - Widget Dasar',
      'Modul 3 - Navigasi & Routing',
      'Modul 4 - Material Design 3',
    ],
  ),
  MenuItemData(
    title: 'Assignments',
    icon: Icons.assignment,
    color: Color(0xFF6A3DC9),
    bg: Color(0xFFEFE8FB),
    items: [
      'HOL Student Dashboard',
      'Tugas Material Design (FoodOrder)',
      'Studi Kasus LibraryReg',
    ],
  ),
  MenuItemData(
    title: 'Grades',
    icon: Icons.grade,
    color: Color(0xFFC62828),
    bg: Color(0xFFFCE6E6),
    items: [
      // Contoh data — ganti dengan nilai asli
      'HOL Student Dashboard — 90',
      'Kuis Widget Dasar — 85',
      'Tugas Material Design — 88',
      'Rata-rata — 87.7',
    ],
  ),
];

class LearningMenuGrid extends StatelessWidget {
  const LearningMenuGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: kMenus.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemBuilder: (context, index) {
        final menu = kMenus[index];
        return Material(
          color: menu.bg,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MenuDetailPage(menu: menu)),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(menu.icon, size: 40, color: menu.color),
                const SizedBox(height: 8),
                Text(
                  menu.title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Halaman terpisah untuk setiap menu
class MenuDetailPage extends StatelessWidget {
  final MenuItemData menu;

  const MenuDetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu.title),
        backgroundColor: menu.color,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: menu.bg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(menu.icon, size: 48, color: menu.color),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    'Halaman ${menu.title}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...menu.items.map(
            (item) => Card(
              color: Colors.white,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: menu.bg,
                  child: Icon(menu.icon, color: menu.color, size: 20),
                ),
                title: Text(item),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
//  COURSES PAGE (tab Bottom Navigation)
// ------------------------------------------------------------
class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  static const _courses = [
    ('Pemrograman Mobile', 'Flutter & Kotlin', Icons.phone_android),
    ('Design & Analysis of Algorithms', 'BFS, A*, BST', Icons.account_tree),
    ('Pemrograman Web', 'HTML, CSS, JavaScript', Icons.language),
    ('Teori Graf', 'Digraph & Planarity', Icons.hub),
    ('Perancangan Perangkat Lunak', 'DDD & Bounded Context', Icons.architecture),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _courses.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final (title, subtitle, icon) = _courses[i];
        return Card(
          color: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFE3EEFB),
              child: Icon(icon, color: kPrimary),
            ),
            title: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(subtitle),
            trailing: const Icon(Icons.chevron_right),
          ),
        );
      },
    );
  }
}

// ------------------------------------------------------------
//  PROFILE PAGE (tab Bottom Navigation)
// ------------------------------------------------------------
class ProfilePage extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  const ProfilePage({
    super.key,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Center(
          child: CircleAvatar(
            radius: 72,
            backgroundColor: kPrimary,
            child: CircleAvatar(
              radius: 68,
              backgroundImage: AssetImage(kFotoProfil),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          kNama,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          kProdi,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade700),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton.icon(
            onPressed: onToggleFavorite,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.pink,
            ),
            label: Text(isFavorite ? 'Favorited' : 'Add to Favorite'),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          color: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: const Column(
            children: [
              _InfoTile(icon: Icons.badge, label: 'NIM', value: kNim),
              Divider(height: 1),
              _InfoTile(icon: Icons.class_, label: 'Kelas', value: kKelas),
              Divider(height: 1),
              _InfoTile(
                  icon: Icons.computer, label: 'Program Studi', value: kProdi),
              Divider(height: 1),
              _InfoTile(
                  icon: Icons.account_balance,
                  label: 'Kampus',
                  value: kKampus),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: kPrimary),
      title: Text(label,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }
}
