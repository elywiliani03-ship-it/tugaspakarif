import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  final List<String> daftarKegiatan = const [
    "Beli makan siang",
    "Bayar listrik",
    "Bayar uang kas sekolah",
    "Beli pulsa",
    "Bensin motor",
    "Beli kuota internet",
    "Menabung",
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: daftarKegiatan.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.indigo,
              child: Icon(Icons.monetization_on, color: Colors.white),
            ),
            title: Text(daftarKegiatan[index]),
            subtitle: const Text("Hari ini"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Aksi ketika item diklik
            },
          ),
        );
      },
    );
  }
}