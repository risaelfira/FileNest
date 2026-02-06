class DokumenData {
  static final List<Map<String, String>> arsipDasar = [];
  static final List<Map<String, String>> arsipInternal = [];
  static final List<Map<String, String>> arsipSurat = [];
  static final List<Map<String, String>> arsipUmum = [];
  static final List<Map<String, String>> berkasKerja = [];
  static final List<Map<String, String>> dokumenKesehatan = [];
  static final List<Map<String, String>> suratKeputusan = [];
  static final List<Map<String, String>> urusanTenaga = [];

  static List<Map<String, String>> byJenis(String jenis) {
    switch (jenis) {
      case 'Arsip Dasar':
        return arsipDasar;
      case 'Arsip Internal':
        return arsipInternal;
      case 'Arsip Surat':
        return arsipSurat;
      case 'Arsip Umum':
        return arsipUmum;
      case 'Berkas Kerja':
        return berkasKerja;
      case 'Dokumen Kesehatan':
        return dokumenKesehatan;
      case 'Surat Keputusan':
        return suratKeputusan;
      case 'Urusan Tenaga':
        return urusanTenaga;
      default:
        return [];
    }
  }
}
