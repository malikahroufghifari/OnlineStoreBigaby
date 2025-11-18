import 'package:flutter/material.dart';
import 'package:kuker_bigaby_sweety/controllers/shopController.dart';

class AccountPage extends StatelessWidget {
  AccountPage({super.key});

  final controller = Shopcontroller();

  @override
  Widget build(BuildContext context) {
    final user = controller.userProfile;

    return Scaffold(
      appBar: AppBar(title: const Text('Akun')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 50),
              ),
            ),
            const SizedBox(height: 20),

            Text("Nama: ${user.nama}", style: const TextStyle(fontSize: 16)),
            Text("Email: ${user.email}", style: const TextStyle(fontSize: 16)),
            Text("Telepon: ${user.nomorTelepon}", style: const TextStyle(fontSize: 16)),
            Text("Alamat: ${user.alamat}", style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Edit Profil (Coming soon)"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
