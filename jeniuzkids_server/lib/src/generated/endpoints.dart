/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:jeniuzkids_server/src/generated/batch_latihan.dart'
    as _iix7cpch;
import 'package:jeniuzkids_server/src/generated/data_siswa_baru.dart'
    as _igsxulbv;
import 'package:jeniuzkids_server/src/generated/isian_bab.dart' as _ikur49jj;
import 'package:jeniuzkids_server/src/generated/isian_soal.dart' as _i2nkxq60;
import 'package:jeniuzkids_server/src/generated/jawaban_sesi.dart' as _iig152yn;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import '../akun/akun_endpoint.dart' as _inn83cfx;
import '../akun/refresh_jwt_tokens_endpoint.dart' as _i61cw6r9;
import '../asesmen/asesmen_endpoint.dart' as _i4mq37vz;
import '../demo/demo_endpoint.dart' as _i46mxkwc;
import '../materi/materi_paket_endpoint.dart' as _i8peyuwi;
import '../pelaporan/pelaporan_endpoint.dart' as _igye7err;
import '../rombel/rombel_pdp_endpoint.dart' as _imqqha0g;
import '../sinkronisasi/sinkronisasi_endpoint.dart' as _ix6zm6pb;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'akun': _inn83cfx.AkunEndpoint()
        ..initialize(
          server,
          'akun',
          null,
        ),
      'refreshJwtTokens': _i61cw6r9.RefreshJwtTokensEndpoint()
        ..initialize(
          server,
          'refreshJwtTokens',
          null,
        ),
      'asesmen': _i4mq37vz.AsesmenEndpoint()
        ..initialize(
          server,
          'asesmen',
          null,
        ),
      'demo': _i46mxkwc.DemoEndpoint()
        ..initialize(
          server,
          'demo',
          null,
        ),
      'materiPaket': _i8peyuwi.MateriPaketEndpoint()
        ..initialize(
          server,
          'materiPaket',
          null,
        ),
      'pelaporan': _igye7err.PelaporanEndpoint()
        ..initialize(
          server,
          'pelaporan',
          null,
        ),
      'rombelPdp': _imqqha0g.RombelPdpEndpoint()
        ..initialize(
          server,
          'rombelPdp',
          null,
        ),
      'sinkronisasi': _ix6zm6pb.SinkronisasiEndpoint()
        ..initialize(
          server,
          'sinkronisasi',
          null,
        ),
    };
    connectors['akun'] = _is.EndpointConnector(
      name: 'akun',
      endpoint: endpoints['akun']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'username': _is.ParameterDescription(
              name: 'username',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'kataSandi': _is.ParameterDescription(
              name: 'kataSandi',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['akun'] as _inn83cfx.AkunEndpoint).login(
                session,
                params['username'],
                params['kataSandi'],
              ),
        ),
      },
    );
    connectors['refreshJwtTokens'] = _is.EndpointConnector(
      name: 'refreshJwtTokens',
      endpoint: endpoints['refreshJwtTokens']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['refreshJwtTokens']
                          as _i61cw6r9.RefreshJwtTokensEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['asesmen'] = _is.EndpointConnector(
      name: 'asesmen',
      endpoint: endpoints['asesmen']!,
      methodConnectors: {
        'soalDiagnostik': _is.MethodConnector(
          name: 'soalDiagnostik',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint)
                  .soalDiagnostik(session),
        ),
        'audioDiagnostik': _is.MethodConnector(
          name: 'audioDiagnostik',
          params: {
            'idSoal': _is.ParameterDescription(
              name: 'idSoal',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint)
                  .audioDiagnostik(
                    session,
                    params['idSoal'],
                  ),
        ),
        'sahkanAsesmenAwal': _is.MethodConnector(
          name: 'sahkanAsesmenAwal',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'skorObservasiLisan': _is.ParameterDescription(
              name: 'skorObservasiLisan',
              type: _is.getType<Map<String, double>>(),
              nullable: false,
            ),
            'jawabanDiagnostik': _is.ParameterDescription(
              name: 'jawabanDiagnostik',
              type: _is.getType<List<_iig152yn.JawabanSesi>>(),
              nullable: false,
            ),
            'idLevelDipilih': _is.ParameterDescription(
              name: 'idLevelDipilih',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'catatanPedagogis': _is.ParameterDescription(
              name: 'catatanPedagogis',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'waktuMulai': _is.ParameterDescription(
              name: 'waktuMulai',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint)
                  .sahkanAsesmenAwal(
                    session,
                    idSiswa: params['idSiswa'],
                    skorObservasiLisan: params['skorObservasiLisan'],
                    jawabanDiagnostik: params['jawabanDiagnostik'],
                    idLevelDipilih: params['idLevelDipilih'],
                    catatanPedagogis: params['catatanPedagogis'],
                    waktuMulai: params['waktuMulai'],
                  ),
        ),
        'buatToken': _is.MethodConnector(
          name: 'buatToken',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint).buatToken(
                    session,
                    params['idSiswa'],
                  ),
        ),
        'masukSesi': _is.MethodConnector(
          name: 'masukSesi',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint).masukSesi(
                    session,
                    params['token'],
                  ),
        ),
        'audioSoal': _is.MethodConnector(
          name: 'audioSoal',
          params: {
            'idSesi': _is.ParameterDescription(
              name: 'idSesi',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'idSoal': _is.ParameterDescription(
              name: 'idSoal',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint).audioSoal(
                    session,
                    params['idSesi'],
                    params['idSoal'],
                  ),
        ),
        'kirimJawaban': _is.MethodConnector(
          name: 'kirimJawaban',
          params: {
            'idSesi': _is.ParameterDescription(
              name: 'idSesi',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'jawaban': _is.ParameterDescription(
              name: 'jawaban',
              type: _is.getType<List<_iig152yn.JawabanSesi>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint)
                  .kirimJawaban(
                    session,
                    params['idSesi'],
                    params['jawaban'],
                  ),
        ),
        'tinjauanSesi': _is.MethodConnector(
          name: 'tinjauanSesi',
          params: {
            'idSesi': _is.ParameterDescription(
              name: 'idSesi',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint)
                  .tinjauanSesi(
                    session,
                    params['idSesi'],
                  ),
        ),
        'sahkanAsesmenUlang': _is.MethodConnector(
          name: 'sahkanAsesmenUlang',
          params: {
            'idSesi': _is.ParameterDescription(
              name: 'idSesi',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'skorObservasiLisan': _is.ParameterDescription(
              name: 'skorObservasiLisan',
              type: _is.getType<Map<String, double>?>(),
              nullable: true,
            ),
            'catatanPedagogis': _is.ParameterDescription(
              name: 'catatanPedagogis',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['asesmen'] as _i4mq37vz.AsesmenEndpoint)
                  .sahkanAsesmenUlang(
                    session,
                    params['idSesi'],
                    skorObservasiLisan: params['skorObservasiLisan'],
                    catatanPedagogis: params['catatanPedagogis'],
                  ),
        ),
      },
    );
    connectors['demo'] = _is.EndpointConnector(
      name: 'demo',
      endpoint: endpoints['demo']!,
      methodConnectors: {
        'resetDataDemo': _is.MethodConnector(
          name: 'resetDataDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['demo'] as _i46mxkwc.DemoEndpoint)
                  .resetDataDemo(session),
        ),
      },
    );
    connectors['materiPaket'] = _is.EndpointConnector(
      name: 'materiPaket',
      endpoint: endpoints['materiPaket']!,
      methodConnectors: {
        'profilAnakPerangkat': _is.MethodConnector(
          name: 'profilAnakPerangkat',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .profilAnakPerangkat(session),
        ),
        'paketOffline': _is.MethodConnector(
          name: 'paketOffline',
          params: {
            'idLevel': _is.ParameterDescription(
              name: 'idLevel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .paketOffline(
                        session,
                        params['idLevel'],
                        params['idSiswa'],
                      ),
        ),
        'audioSoal': _is.MethodConnector(
          name: 'audioSoal',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'idSoal': _is.ParameterDescription(
              name: 'idSoal',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .audioSoal(
                        session,
                        params['idSiswa'],
                        params['idSoal'],
                      ),
        ),
        'ilustrasiSoal': _is.MethodConnector(
          name: 'ilustrasiSoal',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'idSoal': _is.ParameterDescription(
              name: 'idSoal',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .ilustrasiSoal(
                        session,
                        params['idSiswa'],
                        params['idSoal'],
                      ),
        ),
        'daftarBab': _is.MethodConnector(
          name: 'daftarBab',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .daftarBab(session),
        ),
        'detailBab': _is.MethodConnector(
          name: 'detailBab',
          params: {
            'idBab': _is.ParameterDescription(
              name: 'idBab',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .detailBab(
                        session,
                        params['idBab'],
                      ),
        ),
        'simpanBab': _is.MethodConnector(
          name: 'simpanBab',
          params: {
            'bab': _is.ParameterDescription(
              name: 'bab',
              type: _is.getType<_ikur49jj.IsianBab>(),
              nullable: false,
            ),
            'soal': _is.ParameterDescription(
              name: 'soal',
              type: _is.getType<List<_i2nkxq60.IsianSoal>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .simpanBab(
                        session,
                        params['bab'],
                        params['soal'],
                      ),
        ),
        'simpanSoal': _is.MethodConnector(
          name: 'simpanSoal',
          params: {
            'soal': _is.ParameterDescription(
              name: 'soal',
              type: _is.getType<_i2nkxq60.IsianSoal>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .simpanSoal(
                        session,
                        params['soal'],
                      ),
        ),
        'unggahBerkasSoal': _is.MethodConnector(
          name: 'unggahBerkasSoal',
          params: {
            'jenis': _is.ParameterDescription(
              name: 'jenis',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isi': _is.ParameterDescription(
              name: 'isi',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .unggahBerkasSoal(
                        session,
                        params['jenis'],
                        params['isi'],
                      ),
        ),
        'berkasSoal': _is.MethodConnector(
          name: 'berkasSoal',
          params: {
            'kunci': _is.ParameterDescription(
              name: 'kunci',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['materiPaket'] as _i8peyuwi.MateriPaketEndpoint)
                      .berkasSoal(
                        session,
                        params['kunci'],
                      ),
        ),
      },
    );
    connectors['pelaporan'] = _is.EndpointConnector(
      name: 'pelaporan',
      endpoint: endpoints['pelaporan']!,
      methodConnectors: {
        'raporSiswa': _is.MethodConnector(
          name: 'raporSiswa',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pelaporan'] as _igye7err.PelaporanEndpoint)
                  .raporSiswa(
                    session,
                    params['idSiswa'],
                  ),
        ),
        'dasborSekolah': _is.MethodConnector(
          name: 'dasborSekolah',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['pelaporan'] as _igye7err.PelaporanEndpoint)
                  .dasborSekolah(session),
        ),
      },
    );
    connectors['rombelPdp'] = _is.EndpointConnector(
      name: 'rombelPdp',
      endpoint: endpoints['rombelPdp']!,
      methodConnectors: {
        'daftarRombel': _is.MethodConnector(
          name: 'daftarRombel',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .daftarRombel(session),
        ),
        'buatRombel': _is.MethodConnector(
          name: 'buatRombel',
          params: {
            'namaRombel': _is.ParameterDescription(
              name: 'namaRombel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tingkatKelas': _is.ParameterDescription(
              name: 'tingkatKelas',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'tahunAjaran': _is.ParameterDescription(
              name: 'tahunAjaran',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .buatRombel(
                    session,
                    params['namaRombel'],
                    params['tingkatKelas'],
                    params['tahunAjaran'],
                  ),
        ),
        'buatPerangkatKelas': _is.MethodConnector(
          name: 'buatPerangkatKelas',
          params: {
            'idRombel': _is.ParameterDescription(
              name: 'idRombel',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'username': _is.ParameterDescription(
              name: 'username',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'kataSandi': _is.ParameterDescription(
              name: 'kataSandi',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .buatPerangkatKelas(
                    session,
                    params['idRombel'],
                    params['username'],
                    params['kataSandi'],
                  ),
        ),
        'daftarSiswa': _is.MethodConnector(
          name: 'daftarSiswa',
          params: {
            'idRombel': _is.ParameterDescription(
              name: 'idRombel',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .daftarSiswa(
                    session,
                    params['idRombel'],
                  ),
        ),
        'daftarkanSiswa': _is.MethodConnector(
          name: 'daftarkanSiswa',
          params: {
            'idRombel': _is.ParameterDescription(
              name: 'idRombel',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_igsxulbv.DataSiswaBaru>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .daftarkanSiswa(
                    session,
                    params['idRombel'],
                    params['data'],
                  ),
        ),
        'ubahStatusKeanggotaan': _is.MethodConnector(
          name: 'ubahStatusKeanggotaan',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .ubahStatusKeanggotaan(
                    session,
                    params['idSiswa'],
                    params['status'],
                  ),
        ),
        'simpanPersetujuanWali': _is.MethodConnector(
          name: 'simpanPersetujuanWali',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'izinBerbagiTbm': _is.ParameterDescription(
              name: 'izinBerbagiTbm',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .simpanPersetujuanWali(
                    session,
                    params['idSiswa'],
                    params['status'],
                    params['izinBerbagiTbm'],
                  ),
        ),
        'siswaBinaanTbm': _is.MethodConnector(
          name: 'siswaBinaanTbm',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .siswaBinaanTbm(session),
        ),
        'anonimkanSiswa': _is.MethodConnector(
          name: 'anonimkanSiswa',
          params: {
            'idSiswa': _is.ParameterDescription(
              name: 'idSiswa',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'konfirmasiNama': _is.ParameterDescription(
              name: 'konfirmasiNama',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rombelPdp'] as _imqqha0g.RombelPdpEndpoint)
                  .anonimkanSiswa(
                    session,
                    params['idSiswa'],
                    params['konfirmasiNama'],
                  ),
        ),
      },
    );
    connectors['sinkronisasi'] = _is.EndpointConnector(
      name: 'sinkronisasi',
      endpoint: endpoints['sinkronisasi']!,
      methodConnectors: {
        'kirimLatihanBatch': _is.MethodConnector(
          name: 'kirimLatihanBatch',
          params: {
            'batch': _is.ParameterDescription(
              name: 'batch',
              type: _is.getType<_iix7cpch.BatchLatihan>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['sinkronisasi'] as _ix6zm6pb.SinkronisasiEndpoint)
                      .kirimLatihanBatch(
                        session,
                        params['batch'],
                      ),
        ),
      },
    );
  }
}
