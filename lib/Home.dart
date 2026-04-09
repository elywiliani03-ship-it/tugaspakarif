import 'package:flutter/material.dart';
import 'profile.dart';
import 'add_activity.dart';

class Home extends StatelessWidget {
  Home({super.key}); 

  final List<String> daftarKegiatan = [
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
        title: const Text("Dashboard "),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Profile()),
              );
            },
          ),
        ],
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
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Profile()),
                );
              },
            ),
          );
        },
      ),

      // ✅ HANYA DIUBAH BAGIAN INI (ke AddActivity)
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        backgroundColor: Colors.indigo,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddActivity(),
            ),
          );
        },
      ),
    );
  }
}