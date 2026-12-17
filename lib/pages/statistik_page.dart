import 'package:flutter/material.dart';

import '../models/surat.dart';
import '../services/quran_service.dart';

/// Halaman tambahan: menampilkan statistik Al-Qur'an
/// berdasarkan data daftar surat dari eQuran.id API.
class StatistikPage extends StatefulWidget {
  const StatistikPage({super.key});

  @override
  State<StatistikPage> createState() => _StatistikPageState();
}

class _StatistikPageState extends State<StatistikPage> {
  final QuranService _service = QuranService();
  late Future<List<Surat>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.fetchDaftarSurat();
  }

  void _muatUlang() {
    setState(() {
      _future = _service.fetchDaftarSurat();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Statistik Al-Qur'an")),
      body: FutureBuilder<List<Surat>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 48),
                    const SizedBox(height: 8),
                    Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _muatUlang,
                      child: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            );
          }
          return _buildStatistik(snapshot.data ?? []);
        },
      ),
    );
  }

  Widget _buildStatistik(List<Surat> all) {
    final totalSurat = all.length;
    final totalAyat = all.fold<int>(0, (a, s) => a + s.jumlahAyat);
    final rataRata = totalSurat == 0 ? 0 : totalAyat / totalSurat;

    final mekah = all.where((s) => s.tempatTurun == 'Mekah').length;
    final madinah = all.where((s) => s.tempatTurun == 'Madinah').length;
    final pembagi = totalSurat == 0 ? 1 : totalSurat;

    final urut = [...all]..sort((a, b) => b.jumlahAyat.compareTo(a.jumlahAyat));
    final terpanjang = urut.take(5).toList();
    final terpendek = urut.reversed.take(5).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.menu_book,
                label: 'Total surat',
                value: '$totalSurat',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.format_list_numbered,
                label: 'Total ayat',
                value: '$totalAyat',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _StatCard(
          icon: Icons.calculate,
          label: 'Rata-rata ayat per surat',
          value: rataRata.toStringAsFixed(1),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tempat turun',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                _BarTempat(
                  label: 'Mekah',
                  jumlah: mekah,
                  nilai: mekah / pembagi,
                ),
                const SizedBox(height: 12),
                _BarTempat(
                  label: 'Madinah',
                  jumlah: madinah,
                  nilai: madinah / pembagi,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _DaftarCard(judul: '5 surat terpanjang', data: terpanjang),
        const SizedBox(height: 12),
        _DaftarCard(judul: '5 surat terpendek', data: terpendek),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(label, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarTempat extends StatelessWidget {
  const _BarTempat({
    required this.label,
    required this.jumlah,
    required this.nilai,
  });

  final String label;
  final int jumlah;
  final double nilai;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('$jumlah surat'),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: nilai,
          minHeight: 8,
          borderRadius: BorderRadius.circular(8),
        ),
      ],
    );
  }
}

class _DaftarCard extends StatelessWidget {
  const _DaftarCard({required this.judul, required this.data});

  final String judul;
  final List<Surat> data;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Text(
                judul,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            for (final s in data)
              ListTile(
                leading: CircleAvatar(child: Text('${s.nomor}')),
                title: Text(s.namaLatin),
                subtitle: Text(s.arti),
                trailing: Text('${s.jumlahAyat} ayat'),
              ),
          ],
        ),
      ),
    );
  }
}