import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:test/test.dart';

void main() {
  test('setiap kode ERR_* punya kategori 403/422/429 (PRD §8)', () {
    expect(
      {for (final g in KodeGalat.values) g.kode: g.kategori.angka},
      {
        'ERR_UNAUTHORIZED_ROLE': 403,
        'ERR_TIDAK_BERHAK': 403,
        'ERR_LOGIN_GAGAL': 403,
        'ERR_PREREQUISITE_NOT_MET': 422,
        'ERR_CLINICAL_TERM_FORBIDDEN': 422,
        'ERR_OBSERVASI_WAJIB': 422,
        'ERR_CATATAN_PEDAGOGIS_WAJIB': 422,
        'ERR_PEMAHAMAN_ISI_KURANG': 422,
        'ERR_JUMLAH_SOAL_TIDAK_SAH': 422,
        'ERR_AUDIO_WAJIB': 422,
        'ERR_BERKAS_TERLALU_BESAR': 422,
        'ERR_PAKET_TERLALU_BESAR': 422,
        'ERR_KUOTA_ROMBEL_PENUH': 422,
        'ERR_SISWA_DIANONIMKAN': 422,
        'ERR_KATA_SANDI_TERLALU_PENDEK': 422,
        'ERR_USERNAME_TERPAKAI': 422,
        'ERR_NISN_GANDA': 422,
        'ERR_KONFIRMASI_NAMA_TIDAK_COCOK': 422,
        'ERR_MASUKAN_TIDAK_SAH': 422,
        'ERR_MODE_DEMO_MATI': 403,
        'ERR_TERLALU_BANYAK_PERCOBAAN': 429,
      },
    );
  });

  test('dibaca kembali dari kode', () {
    expect(KodeGalat.dariKode('ERR_OBSERVASI_WAJIB'), KodeGalat.observasiWajib);
    expect(() => KodeGalat.dariKode('ERR_LAIN'), throwsArgumentError);
  });
}
