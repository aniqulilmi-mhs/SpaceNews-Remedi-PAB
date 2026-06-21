import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data Dummy ini ya aslab
    final List<Map<String, String>> dummyNotifications = [
      {
        'title': 'SpaceX Berhasil Mendarat!',
        'time': '10 Menit yang lalu',
        'desc': 'Misi peluncuran satelit terbaru berhasil diselesaikan.',
      },
      {
        'title': 'NASA Merilis Foto Terbaru',
        'time': '2 Jam yang lalu',
        'desc': 'Teleskop James Webb menemukan galaksi terjauh.',
      },
      {
        'title': 'Misi Mars Selanjutnya',
        'time': '1 Hari yang lalu',
        'desc': 'Persiapan pengiriman rover baru menuju planet merah.',
      },
      {
        'title': 'Selamat Datang!',
        'time': '2 Hari yang lalu',
        'desc': 'Terima kasih telah bergabung di SpaceNews Core.',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Notifikasi',
          style: TextStyle(
            color: Color(0xFF1A2536),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: dummyNotifications.length,
        itemBuilder: (context, index) {
          final notif = dummyNotifications[index];
          return Container(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_active,
                  color: Colors.blue,
                ),
              ),
              title: Text(
                notif['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(notif['desc']!, style: const TextStyle(fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(
                    notif['time']!,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
