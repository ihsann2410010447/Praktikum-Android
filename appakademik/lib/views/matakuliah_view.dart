import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../controllers/matakuliah_controller.dart';
import '../models/mata_kuliah.dart';

class MatakuliahView extends StatefulWidget {
  const MatakuliahView({super.key});

  @override
  State<MatakuliahView> createState() => _MatakuliahViewState();
}

class _MatakuliahViewState extends State<MatakuliahView> {
  final api = ApiService();
  late Future<List<MataKuliah>> futureMataKuliah;

  @override
  void initState() {
    super.initState();
    futureMataKuliah = api.fetchMataKuliah();
  }

  void muatUlang() {
    setState(() {
      futureMataKuliah = api.fetchMataKuliah();
    });
  }

  void pesan(String teks) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(teks)));
  }

  Future<void> generatePdf(List<MataKuliah> daftar) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Text('Laporan Mata Kuliah',
              style: const pw.TextStyle(fontSize: 24)),
          pw.SizedBox(height: 20),
          pw.TableHelper.fromTextArray(
            headers: ['Kode', 'Mata Kuliah', 'SKS', 'Semester'],
            data: daftar
                .map((m) => [m.kode, m.matakuliah, '${m.sks}', '${m.semester}'])
                .toList(),
          ),
        ],
      ),
    );
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  Widget kolom(TextEditingController c, String label, {bool angka = false}) {
    return TextField(
      controller: c,
      keyboardType: angka ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(labelText: label),
    );
  }

  Future<void> showForm({MataKuliah? data}) {
    final kode = TextEditingController(text: data?.kode);
    final nama = TextEditingController(text: data?.matakuliah);
    final sks = TextEditingController(text: data?.sks.toString());
    final semester = TextEditingController(text: data?.semester.toString());

    return showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(data == null ? 'Tambah Mata Kuliah' : 'Ubah Mata Kuliah'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              kolom(kode, 'Kode'),
              kolom(nama, 'Nama Mata Kuliah'),
              kolom(sks, 'SKS', angka: true),
              kolom(semester, 'Semester', angka: true),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final jumlahSks = int.tryParse(sks.text);
              final smt = int.tryParse(semester.text);
              if (kode.text.isEmpty ||
                  nama.text.isEmpty ||
                  jumlahSks == null ||
                  smt == null) {
                pesan('Isi semua kolom. SKS dan Semester harus angka.');
                return;
              }
              final mk = MataKuliah(
                id: data?.id ?? 0,
                kode: kode.text,
                matakuliah: nama.text,
                sks: jumlahSks,
                semester: smt,
              );
              try {
                if (data == null) {
                  await api.createMataKuliah(mk);
                } else {
                  await api.updateMataKuliah(data.id, mk);
                }
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (mounted) muatUlang();
              } catch (e) {
                if (mounted) pesan('$e');
              }
            },
            child: Text(data == null ? 'Tambah' : 'Ubah'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
        ],
      ),
    );
  }

  Future<void> hapus(MataKuliah data) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Data'),
        content: Text('Yakin ingin menghapus ${data.matakuliah}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;
    try {
      await api.deleteMataKuliah(data.id);
      if (mounted) muatUlang();
    } catch (e) {
      if (mounted) pesan('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mata Kuliah'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: showForm),
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              try {
                await generatePdf(await futureMataKuliah);
              } catch (e) {
                if (mounted) pesan('$e');
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<List<MataKuliah>>(
        future: futureMataKuliah,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final daftar = snapshot.data ?? [];
          if (daftar.isEmpty) {
            return const Center(child: Text('Data Mata Kuliah Kosong'));
          }
          return ListView.builder(
            itemCount: daftar.length,
            itemBuilder: (context, index) {
              final mk = daftar[index];
              return ListTile(
                title: Text(mk.matakuliah),
                subtitle: Text('Kode: ${mk.kode}, SKS: ${mk.sks}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => showForm(data: mk),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => hapus(mk),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}