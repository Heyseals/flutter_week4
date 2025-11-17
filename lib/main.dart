import 'package:flutter/material.dart';

void main() => runApp(const CatLoverApp());

class CatLoverApp extends StatelessWidget {
  const CatLoverApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cat Lover',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Kanit',
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class Cat {
  final String id;
  final String imageUrl;
  final String name;
  final String breed;
  final String sex;
  final String age;
  final String description;
  final List<String> personality;
  bool isFavorite;

  Cat({
    required this.id,
    required this.imageUrl,
    required this.name,
    required this.breed,
    required this.sex,
    required this.age,
    required this.description,
    required this.personality,
    this.isFavorite = false,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final List<Cat> cats = [
    Cat(
      id: '1',
      imageUrl: 'https://hips.hearstapps.com/hmg-prod/images/white-cat-breeds-kitten-in-grass-67bf648a54a3b.jpg?crop=0.668xw:1.00xh;0.167xw,0&resize=1200:*',
      name: 'น้องมิ้นท์',
      breed: 'เปอร์เซีย',
      sex: 'ผู้',
      age: '2 ปี',
      description: 'แมวสีขาวสวยงาม ขนฟูนุ่ม ชอบนอนและเล่นกับของเล่น',
      personality: ['เงียบ', 'น่ารัก', 'ขี้อ้อน'],
    ),
    Cat(
      id: '2',
      imageUrl: 'https://images.squarespace-cdn.com/content/v1/607f89e638219e13eee71b1e/1684821560422-SD5V37BAG28BURTLIXUQ/michael-sum-LEpfefQf4rU-unsplash.jpg',
      name: 'น้องส้ม',
      breed: 'แมวส้ม',
      sex: 'เมีย',
      age: '1 ปี 3 เดือน',
      description: 'แมวส้มสดใส กระตือรือร้น ชอบวิ่งเล่นและสำรวจ',
      personality: ['ซนซ่าน', 'ร่าเริง', 'ใจดี'],
    ),
    Cat(
      id: '3',
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDCsqRYLAFDdL4Ix_AHai7kNVyoPV9Ssv1xg&s',
      name: 'น้องจุ๊บ',
      breed: 'แมวบ้าน',
      sex: 'ผู้',
      age: '5 เดือน',
      description: 'แมวน้อยกำลังเติบโต ขี้เล่น อยากรู้อยากเห็น',
      personality: ['ซุกซน', 'อยากรู้', 'เล่นดี'],
    ),
    Cat(
      id: '4',
      imageUrl: 'https://cdn.pixabay.com/photo/2024/02/17/00/18/cat-8578562_1280.jpg',
      name: 'น้องควันหลง',
      breed: 'สก็อตติช โฟลด์',
      sex: 'เมีย',
      age: '3 ปี',
      description: 'แมวสีเทา หูพับน่ารัก มีเสน่ห์เฉพาะตัว',
      personality: ['สงบ', 'นุ่มนวล', 'รักสันโดษ'],
    ),
    Cat(
      id: '5',
      imageUrl: 'https://static.thairath.co.th/media/dFQROr7oWzulq5Fa5nTuAj8XxgemDlNPwr4XpZlsI8KqaBeBjElXGrkcm7fEKxl8KDc.webp',
      name: 'น้องดำ',
      breed: 'บอมเบย์',
      sex: 'ผู้',
      age: '4 ปี',
      description: 'แมวดำขลิบ ดูดี มีเสน่ห์ลึกลับและน่าหลงใหล',
      personality: ['ลึกลับ', 'ฉลาด', 'เลือกคนเล่น'],
    ),
  ];

  List<Cat> get favoriteCats => cats.where((cat) => cat.isFavorite).toList();

  void toggleFavorite(String catId) {
    setState(() {
      final cat = cats.firstWhere((c) => c.id == catId);
      cat.isFavorite = !cat.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      CatListPage(cats: cats, onToggleFavorite: toggleFavorite),
      FavoritePage(cats: favoriteCats, onToggleFavorite: toggleFavorite),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.pets),
            selectedIcon: Icon(Icons.pets),
            label: 'แมวทั้งหมด',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'รายการโปรด',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'โปรไฟล์',
          ),
        ],
      ),
    );
  }
}

class CatListPage extends StatelessWidget {
  final List<Cat> cats;
  final Function(String) onToggleFavorite;

  const CatListPage({
    Key? key,
    required this.cats,
    required this.onToggleFavorite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text(
          '🐱 แอปคนรักแมว',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.orange[400],
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cats.length,
        itemBuilder: (context, index) {
          return CatCard(
            cat: cats[index],
            onToggleFavorite: () => onToggleFavorite(cats[index].id),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CatDetailPage(
                  cat: cats[index],
                  onToggleFavorite: () => onToggleFavorite(cats[index].id),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class CatCard extends StatelessWidget {
  final Cat cat;
  final VoidCallback onToggleFavorite;
  final VoidCallback onTap;

  const CatCard({
    Key? key,
    required this.cat,
    required this.onToggleFavorite,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    cat.imageUrl,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 240,
                        color: Colors.grey[300],
                        child: const Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 240,
                        color: Colors.grey[300],
                        child: const Icon(Icons.error, size: 50),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    onPressed: onToggleFavorite,
                    icon: Icon(
                      cat.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: cat.isFavorite ? Colors.red : Colors.white,
                    ),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        cat.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        cat.sex == 'ผู้' ? Icons.male : Icons.female,
                        color: cat.sex == 'ผู้' ? Colors.blue : Colors.pink,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.pets, size: 18, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('พันธุ์: ${cat.breed}'),
                      const SizedBox(width: 16),
                      const Icon(Icons.cake, size: 18, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('อายุ: ${cat.age}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: cat.personality.map((trait) {
                      return Chip(
                        label: Text(trait, style: const TextStyle(fontSize: 12)),
                        backgroundColor: Colors.orange[100],
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      );
                    }).toList(),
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

class CatDetailPage extends StatelessWidget {
  final Cat cat;
  final VoidCallback onToggleFavorite;

  const CatDetailPage({
    Key? key,
    required this.cat,
    required this.onToggleFavorite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                cat.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: Colors.black, blurRadius: 10)],
                ),
              ),
              background: Image.network(
                cat.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            actions: [
              IconButton(
                onPressed: onToggleFavorite,
                icon: Icon(
                  cat.isFavorite ? Icons.favorite : Icons.favorite_border,
                ),
                color: cat.isFavorite ? Colors.red : Colors.white,
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      InfoCard(
                        icon: Icons.pets,
                        title: 'พันธุ์',
                        value: cat.breed,
                      ),
                      const SizedBox(width: 16),
                      InfoCard(
                        icon: cat.sex == 'ผู้' ? Icons.male : Icons.female,
                        title: 'เพศ',
                        value: cat.sex,
                      ),
                      const SizedBox(width: 16),
                      InfoCard(
                        icon: Icons.cake,
                        title: 'อายุ',
                        value: cat.age,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'เกี่ยวกับน้องแมว',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    cat.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'นิสัยและบุคลิก',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: cat.personality.map((trait) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange[400],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          trait,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('ติดต่อเพื่อนำ${cat.name}กลับบ้าน 🏠'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: const Icon(Icons.phone),
                      label: const Text('ติดต่อเจ้าของ'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.orange[400],
                        foregroundColor: Colors.white,
                        textStyle: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.orange[50],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.orange[400], size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FavoritePage extends StatelessWidget {
  final List<Cat> cats;
  final Function(String) onToggleFavorite;

  const FavoritePage({
    Key? key,
    required this.cats,
    required this.onToggleFavorite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text(
          '❤️ รายการโปรด',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange[400],
        foregroundColor: Colors.white,
      ),
      body: cats.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'ยังไม่มีแมวในรายการโปรด',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'กดที่ไอคอนหัวใจเพื่อเพิ่มแมวที่ชอบ',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cats.length,
              itemBuilder: (context, index) {
                return CatCard(
                  cat: cats[index],
                  onToggleFavorite: () => onToggleFavorite(cats[index].id),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CatDetailPage(
                        cat: cats[index],
                        onToggleFavorite: () => onToggleFavorite(cats[index].id),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: const Text(
          '👤 โปรไฟล์',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.orange[400],
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundColor: Colors.orange,
            child: Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'คนรักแมว',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'catlover@example.com',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('ตั้งค่า'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('การแจ้งเตือน'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help),
                  title: const Text('ช่วยเหลือ'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('เกี่ยวกับแอป'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Cat Lover App',
                      applicationVersion: '1.0.0',
                      applicationIcon: const Icon(Icons.pets, size: 50),
                      children: [
                        const Text('แอปพลิเคชันสำหรับคนรักแมว'),
                        const Text('พัฒนาด้วย Flutter'),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}