import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ======= APLIKASI UTAMA =======
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

// ======= HALAMAN HOME =======
class Home extends StatelessWidget {
  const Home({super.key});

  final List<String> daftarKegiatan = const [
    "Beli makan siang",
    "Bayar listrik",
    "Bayar uang kas sekolah",
    "Beli pulsa",
    "Bensin motor",
    "Beli kuota internet",
    "Menabung",
    "Bayar Internet",
    "Belanja bulanan",
    "Investasi saham",
    "Donasi",
    "Cicilan motor"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: daftarKegiatan.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: index % 2 == 0 ? Colors.blue : Colors.green,
                child: const Icon(Icons.monetization_on, color: Colors.white),
              ),
              title: Text(daftarKegiatan[index]),
              subtitle: const Text("Hari ini"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              // Tidak ada action saat klik, sesuai tugas guru
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        backgroundColor: Colors.indigo,
        onPressed: () {
          // Membuka halaman tambah kegiatan
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddActivity()),
          );
        },
      ),
    );
  }
}

// ======= HALAMAN TAMBAH KEGIATAN =======
class AddActivity extends StatefulWidget {
  const AddActivity({super.key});

  @override
  State<AddActivity> createState() => _AddActivityState();
}

class _AddActivityState extends State<AddActivity> {
  final TextEditingController _controllerKegiatan = TextEditingController();

  @override
  void dispose() {
    _controllerKegiatan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Kegiatan')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controllerKegiatan,
              decoration: const InputDecoration(
                labelText: 'Nama Kegiatan',
                hintText: "Contoh: Beli Buku",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50)),
              onPressed: () {
                if (_controllerKegiatan.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Nama kegiatan tidak boleh kosong')),
                  );
                } else {
                  // ✅ Print nama kegiatan ke terminal
                  print("Data Tersimpan: ${_controllerKegiatan.text}");

                  // ✅ Kembali ke halaman Home
                  Navigator.pop(context); // jangan push
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}