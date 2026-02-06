import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../services/api_service.dart';
import '../database/db_helper.dart';

class UploadDokumenPage extends StatefulWidget {
  const UploadDokumenPage({super.key});

  @override
  State<UploadDokumenPage> createState() => _UploadDokumenPageState();
}

class _UploadDokumenPageState extends State<UploadDokumenPage> {
  String? jenis;
  Uint8List? bytes;
  String? filename;
  final TextEditingController judulCtrl = TextEditingController();
  bool loading = false;

  bool get canUpload =>
      jenis != null &&
      bytes != null &&
      judulCtrl.text.trim().isNotEmpty &&
      !loading;

  // ================= PICK FILE =================
  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: true);
    if (result == null) return;

    final file = result.files.first;

    if (file.size > 20 * 1024 * 1024) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maksimal ukuran file 20 MB'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      bytes = file.bytes;
      filename = file.name;
    });
  }

  // ================= UPLOAD =================
  Future<void> upload() async {
    if (!canUpload) return;

    setState(() => loading = true);

    final savedName =
        await ApiService.uploadFile(bytes!, filename!);

    if (!mounted) return;

    setState(() => loading = false);

    if (savedName != null) {
      await DBHelper.insertDokumen({
        'judul': judulCtrl.text.trim(),
        'jenis': jenis,
        'filename': savedName,
        'ukuran': '${(bytes!.length / 1024).toStringAsFixed(1)} KB',
        'download': 0,
      });

      // ✅ SNACKBAR HIJAU DI BAWAH
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Dokumen berhasil diupload'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(16),
          duration: Duration(seconds: 3),
        ),
      );

      // reset form (siap upload lagi)
      setState(() {
        jenis = null;
        bytes = null;
        filename = null;
        judulCtrl.clear();
      });
    } else {
      // ❌ GAGAL
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Upload gagal, cek koneksi / server'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(16),
        ),
      );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Dokumen')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<String>(
              hint: const Text('Pilih Jenis Arsip'),
              value: jenis,
              items: const [
                'Arsip Dasar',
                'Arsip Internal',
                'Arsip Surat',
                'Arsip Umum',
                'Berkas Kerja',
                'Dokumen Kesehatan',
                'Surat Keputusan',
                'Urusan Tenaga',
              ]
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => jenis = v),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: judulCtrl,
              decoration: const InputDecoration(
                labelText: 'Judul Dokumen',
              ),
            ),
            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: pickFile,
              icon: const Icon(Icons.attach_file),
              label: Text(filename ?? 'Pilih File'),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: canUpload ? upload : null,
                icon: loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.cloud_upload),
                label: const Text('Upload'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
