import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final List<String> notifications = [
    "🚀 SpaceX berhasil meluncurkan roket terbaru",
    "🛰️ NASA merilis foto terbaru dari Mars",
    "🌍 ISS melakukan penelitian baru di luar angkasa",
    "☄️ Ditemukan asteroid baru dekat bumi",
    "🔭 Teleskop James Webb mengirim data terbaru",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(notifications[index]),
            ),
          );
        },
      ),
    );
  }
}