import 'package:flutter/material.dart';
import 'upload_dokumen_page.dart';
import 'dokumen_list_page.dart';
import 'login_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FileNest Dashboard'),
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'FileNest',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),

            // ===== UPLOAD =====
            ListTile(
              leading: const Icon(Icons.upload_file),
              title: const Text('Upload Dokumen'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UploadDokumenPage(),
                  ),
                );
              },
            ),

            const Divider(),

            // ===== LIST DOKUMEN =====
            ...[
              'Arsip Dasar',
              'Arsip Internal',
              'Arsip Surat',
              'Arsip Umum',
              'Berkas Kerja',
              'Dokumen Kesehatan',
              'Surat Keputusan',
              'Urusan Tenaga',
            ].map(
              (e) => ListTile(
                title: Text(e),
                leading: const Icon(Icons.folder),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DokumenListPage(jenis: e),
                    ),
                  );
                },
              ),
            ),

            const Divider(),

            // ===== LOGOUT =====
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // ================= BODY =================
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: const [
            _StatCard(
              title: 'JENIS DOKUMEN',
              value: '8',
              icon: Icons.insert_drive_file,
              color: Colors.blue,
            ),
            _StatCard(
              title: 'TOTAL DOKUMEN',
              value: '0',
              icon: Icons.folder,
              color: Colors.green,
            ),
            _StatCard(
              title: 'DOKUMEN BARU',
              value: '0',
              icon: Icons.new_releases,
              color: Colors.orange,
            ),
            _StatCard(
              title: 'TOTAL DOWNLOAD',
              value: '0',
              icon: Icons.cloud_download,
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }
}

// ================= STAT CARD =================
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const Spacer(),
            Text(title),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
