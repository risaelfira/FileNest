import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class DokumenListPage extends StatefulWidget {
  final String jenis;
  const DokumenListPage({super.key, required this.jenis});

  @override
  State<DokumenListPage> createState() =>
      _DokumenListPageState();
}

class _DokumenListPageState extends State<DokumenListPage> {
  List<Map<String, dynamic>> data = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future load() async {
    final res = await DBHelper.getByJenis(widget.jenis);
    setState(() => data = res);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.jenis)),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada dokumen'))
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (_, i) {
                final d = data[i];
                return Card(
                  margin: const EdgeInsets.all(12),
                  child: ListTile(
                    title: Text(d['judul']),
                    subtitle: Text(
                        'Ukuran ${d['ukuran']} • Download ${d['download']}'),
                    trailing:
                        const Icon(Icons.download),
                  ),
                );
              },
            ),
    );
  }
}
