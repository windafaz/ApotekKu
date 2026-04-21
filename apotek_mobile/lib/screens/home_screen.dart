import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/obat_provider.dart';
import '../models/obat.dart';
import 'form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) context.read<ObatProvider>().fetchObat();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Obat'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context,
              MaterialPageRoute(builder: (_) => const FormScreen()));
          if (mounted) context.read<ObatProvider>().fetchObat();
        },
        child: const Icon(Icons.add),
      ),
      body: Consumer<ObatProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 60),
                  const SizedBox(height: 16),
                  const Text('Gagal memuat data',
                      style: TextStyle(fontSize: 18)),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => provider.fetchObat(),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }
          if (provider.obatList.isEmpty) {
            return const Center(child: Text('Belum ada data obat'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.obatList.length,
            itemBuilder: (context, index) {
              final obat = provider.obatList[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue[700],
                    child: Text('${obat.id}',
                        style: const TextStyle(color: Colors.white)),
                  ),
                  title: Text(obat.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                      'Stok: ${obat.stok} | Harga: Rp ${obat.harga.toStringAsFixed(0)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () async {
                          await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => FormScreen(obat: obat)));
                          if (mounted) provider.fetchObat();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () =>
                            _confirmDelete(context, provider, obat),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, ObatProvider provider, Obat obat) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Obat'),
        content: Text('Yakin ingin menghapus "${obat.nama}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal')),
          TextButton(
              onPressed: () {
                provider.deleteObat(obat.id);
                Navigator.pop(context);
              },
              child:
                  const Text('Hapus', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
  }
}