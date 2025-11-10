import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Wisata Semarang',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const WisataPage(),
    );
  }
}

class WisataPage extends StatefulWidget {
  const WisataPage({super.key});

  @override
  State<WisataPage> createState() => _WisataPageState();
}

class _WisataPageState extends State<WisataPage> {
  bool tampilGrid = false;

  final List<Map<String, dynamic>> wisataList = [
    {
      'nama': 'Kota Lama Semarang',
      'lokasi': 'Jl. Letjen Suprapto, Semarang Tengah',
      'gambar': 'assets/images/kota_lama.jpg',
      'deskripsi':
          'Kawasan bersejarah dengan arsitektur Belanda yang ikonik dan suasana tempo dulu.',
    },
    {
      'nama': 'Lawang Sewu',
      'lokasi': 'Jl. Pemuda No.160, Semarang',
      'gambar': 'assets/images/lawang_sewu.jpg',
      'deskripsi':
          'Bangunan bersejarah peninggalan Belanda dengan seribu pintu yang megah.',
    },
    {
      'nama': 'Masjid Agung Jawa Tengah',
      'lokasi': 'Jl. Gajah Raya, Gayamsari',
      'gambar': 'assets/images/masjid_agung.jpg',
      'deskripsi':
          'Masjid besar dengan arsitektur indah, dilengkapi payung hidrolik seperti di Madinah.',
    },
    {
      'nama': 'Klenteng Sam Poo Kong',
      'lokasi': 'Jl. Simongan No.129, Semarang Barat',
      'gambar': 'assets/images/sampookong.jpg',
      'deskripsi':
          'Tempat ibadah dan wisata sejarah yang memadukan budaya Tionghoa dan Jawa.',
    },
    {
      'nama': 'Simpang Lima Semarang',
      'lokasi': 'Jl. Ahmad Yani, Semarang Tengah',
      'gambar': 'assets/images/simpang_lima.jpg',
      'deskripsi':
          'Alun-alun kota yang menjadi pusat keramaian dan tempat rekreasi warga Semarang.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Wisata Semarang'),
        actions: [
          IconButton(
            icon: Icon(tampilGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                tampilGrid = !tampilGrid;
              });
            },
          ),
        ],
      ),
      body: tampilGrid ? buildGridView() : buildListView(),
    );
  }

  Widget buildListView() {
    return ListView.builder(
      itemCount: wisataList.length,
      itemBuilder: (context, index) {
        final wisata = wisataList[index];
        return Card(
          margin: const EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                wisata['gambar'],
                width: 70,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              wisata['nama'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(wisata['lokasi']),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailPage(wisata: wisata)),
              );
            },
          ),
        );
      },
    );
  }

  Widget buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: wisataList.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final wisata = wisataList[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(wisata: wisata)),
            );
          },
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(wisata['gambar'], fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    wisata['nama'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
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

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> wisata;
  const DetailPage({super.key, required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(wisata['nama'])),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(wisata['gambar'], fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    wisata['nama'],
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.redAccent),
                      const SizedBox(width: 5),
                      Expanded(child: Text(wisata['lokasi'])),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    wisata['deskripsi'],
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.justify,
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
